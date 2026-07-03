import SwiftUI

struct SegmentEditorSheet: View {
    @Environment(\.dismiss) private var dismiss

    let date: Date
    var onSave: (WorkSegment) -> Void

    @State private var start: Date
    @State private var end: Date
    @State private var breakMinutes: Int

    private let breakOptions = [0, 15, 30, 45, 60]

    init(date: Date, onSave: @escaping (WorkSegment) -> Void) {
        self.date = date
        self.onSave = onSave
        let calendar = Calendar.current
        _start = State(initialValue: calendar.date(bySettingHour: 8, minute: 0, second: 0, of: date) ?? date)
        _end = State(initialValue: calendar.date(bySettingHour: 16, minute: 30, second: 0, of: date) ?? date)
        _breakMinutes = State(initialValue: 30)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Zeitraum") {
                    DatePicker("Beginn", selection: $start, displayedComponents: .hourAndMinute)
                        .datePickerStyle(.wheel)
                        .tint(Color("Dawn"))
                    DatePicker("Ende", selection: $end, displayedComponents: .hourAndMinute)
                        .datePickerStyle(.wheel)
                        .tint(Color("Dusk"))
                }

                Section("Pause") {
                    Picker("Pause", selection: $breakMinutes) {
                        ForEach(breakOptions, id: \.self) { minutes in
                            Text(minutes == 0 ? "Keine Pause" : "\(minutes) Minuten").tag(minutes)
                        }
                    }
                    .pickerStyle(.menu)
                }

                if end <= start {
                    Text("Das Ende muss nach dem Beginn liegen.")
                        .font(.footnote)
                        .foregroundStyle(Color("Debit"))
                }
            }
            .navigationTitle("Zeitraum")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Sichern") {
                        onSave(WorkSegment(date: date, start: start, end: end, breakMinutes: breakMinutes))
                        dismiss()
                    }
                    .disabled(end <= start)
                }
            }
        }
    }
}
