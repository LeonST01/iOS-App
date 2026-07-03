import SwiftUI
import SwiftData

struct TodayView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Query(sort: \WorkSegment.start) private var allSegments: [WorkSegment]

    @State private var isPresentingEditor = false

    private let today = Date.now
    private let calendar = Calendar.current

    private var todaysSegments: [WorkSegment] {
        allSegments
            .filter { calendar.isDate($0.date, inSameDayAs: today) }
            .sorted { $0.start < $1.start }
    }

    private var totalToday: Double {
        todaysSegments.reduce(0) { $0 + $1.durationHours }
    }

    var body: some View {
        NavigationStack {
            Group {
                // In Landscape/größerer Breite (z.B. iPad oder iPhone quer im Split View)
                // stehen Liste und Tagessumme nebeneinander statt untereinander.
                if horizontalSizeClass == .regular {
                    HStack(alignment: .top, spacing: 24) {
                        segmentList
                        summaryCard
                            .frame(width: 220)
                    }
                    .padding()
                } else {
                    VStack(spacing: 16) {
                        segmentList
                        summaryCard
                    }
                    .padding()
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    VStack(alignment: .leading, spacing: 0) {
                        Text(today.weekdayLabel)
                            .font(.caption)
                            .textCase(.uppercase)
                            .foregroundStyle(.secondary)
                        Text(today.dayMonthLabel)
                            .font(.headline)
                    }
                }
            }
            .sheet(isPresented: $isPresentingEditor) {
                SegmentEditorSheet(date: today) { segment in
                    modelContext.insert(segment)
                }
            }
        }
    }

    private var segmentList: some View {
        List {
            ForEach(todaysSegments) { segment in
                SegmentRow(segment: segment)
                    .swipeActions {
                        Button(role: .destructive) {
                            modelContext.delete(segment)
                        } label: {
                            Label("Löschen", systemImage: "trash")
                        }
                    }
            }

            Button {
                isPresentingEditor = true
            } label: {
                Label("Zeitraum hinzufügen", systemImage: "plus")
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }

    private var summaryCard: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Heute gesamt")
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(totalToday.plainHoursLabel)
                .font(.system(.title2, design: .monospaced))
                .fontWeight(.bold)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}
