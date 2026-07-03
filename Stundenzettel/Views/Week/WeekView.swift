import SwiftUI
import SwiftData

struct WeekView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Query private var allSegments: [WorkSegment]
    @Query private var settingsList: [AppSettings]

    private let calendar = Calendar.current
    private let today = Date.now

    private var settings: AppSettings { settingsList.first ?? AppSettings() }

    private var weekInterval: DateInterval {
        BalanceCalculator.weekInterval(containing: today, calendar: calendar)
    }

    private var weekDays: [Date] {
        (0..<7).compactMap { calendar.date(byAdding: .day, value: $0, to: weekInterval.start) }
    }

    private var weekTotal: Double {
        BalanceCalculator.weekSummary(for: weekInterval, segments: allSegments)
    }

    private var weekTarget: Double {
        BalanceCalculator.targetHours(for: weekInterval, settings: settings, calendar: calendar)
    }

    private var runningBalance: Double {
        BalanceCalculator.runningBalance(upTo: today, segments: allSegments, settings: settings, calendar: calendar)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                if horizontalSizeClass == .regular {
                    HStack(alignment: .top, spacing: 32) {
                        BalanceRing(balanceHours: runningBalance, weekDeltaHours: weekTotal - weekTarget)
                            .padding(.top, 12)
                        dayList
                    }
                    .padding()
                } else {
                    VStack(spacing: 20) {
                        BalanceRing(balanceHours: runningBalance, weekDeltaHours: weekTotal - weekTarget)
                        dayList
                    }
                    .padding()
                }
            }
            .navigationTitle("Diese Woche")
        }
    }

    private var dayList: some View {
        VStack(spacing: 10) {
            ForEach(weekDays, id: \.self) { day in
                let isWorkday = settings.workdays.contains(
                    Weekday(rawValue: calendar.component(.weekday, from: day)) ?? .monday
                )
                let targetPerDay = isWorkday && !settings.workdays.isEmpty
                    ? settings.weeklyTargetHours / Double(settings.workdays.count)
                    : 0
                DayBar(
                    date: day,
                    hours: BalanceCalculator.daySummary(for: day, segments: allSegments, calendar: calendar),
                    isToday: calendar.isDate(day, inSameDayAs: today),
                    isWorkday: isWorkday,
                    targetPerDay: targetPerDay
                )
            }
        }
        .frame(maxWidth: 420)
    }
}

private struct DayBar: View {
    let date: Date
    let hours: Double
    let isToday: Bool
    let isWorkday: Bool
    let targetPerDay: Double

    private var fraction: Double {
        guard targetPerDay > 0 else { return 0 }
        return hours / targetPerDay
    }

    var body: some View {
        HStack(spacing: 12) {
            Text(String(date.weekdayLabel.prefix(2)))
                .font(.caption.weight(.semibold))
                .foregroundStyle(isToday ? Color("Dusk") : .secondary)
                .frame(width: 26, alignment: .leading)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color(.tertiarySystemFill))
                    Capsule()
                        .fill(fraction > 1 ? Color("Credit") : Color("Dusk"))
                        .frame(width: geo.size.width * min(max(fraction, 0), 1.0))
                }
            }
            .frame(height: 8)

            Text(isWorkday ? hours.plainHoursLabel : "–")
                .font(.system(.caption, design: .monospaced))
                .foregroundStyle(.secondary)
                .frame(width: 56, alignment: .trailing)
        }
        .opacity(isWorkday ? 1 : 0.4)
    }
}
