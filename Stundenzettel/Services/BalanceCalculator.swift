import Foundation

/// Reine Rechenlogik für Tages-, Wochen- und Gesamtsaldo. Nichts hiervon wird
/// gespeichert – alles wird bei Bedarf aus den WorkSegments abgeleitet.
enum BalanceCalculator {
    static func daySummary(for date: Date, segments: [WorkSegment], calendar: Calendar = .current) -> Double {
        segments
            .filter { calendar.isDate($0.date, inSameDayAs: date) }
            .reduce(0) { $0 + $1.durationHours }
    }

    static func weekInterval(containing date: Date, calendar: Calendar = .current) -> DateInterval {
        calendar.dateInterval(of: .weekOfYear, for: date) ?? DateInterval(start: date, duration: 0)
    }

    static func weekSummary(for interval: DateInterval, segments: [WorkSegment]) -> Double {
        segments
            .filter { interval.contains($0.date) }
            .reduce(0) { $0 + $1.durationHours }
    }

    /// Verteilt die Wochensollstunden gleichmäßig auf die konfigurierten Arbeitstage,
    /// die tatsächlich in das übergebene Intervall fallen.
    static func targetHours(for interval: DateInterval, settings: AppSettings, calendar: Calendar = .current) -> Double {
        guard !settings.workdays.isEmpty else { return 0 }
        let perDayTarget = settings.weeklyTargetHours / Double(settings.workdays.count)

        var matchingDays = 0
        var cursor = interval.start
        while cursor < interval.end {
            if let weekday = Weekday(rawValue: calendar.component(.weekday, from: cursor)),
               settings.workdays.contains(weekday) {
                matchingDays += 1
            }
            guard let next = calendar.date(byAdding: .day, value: 1, to: cursor) else { break }
            cursor = next
        }
        return perDayTarget * Double(matchingDays)
    }

    /// Kumuliertes Saldo seit settings.balanceStartDate bis einschließlich der Woche von `date`.
    static func runningBalance(upTo date: Date, segments: [WorkSegment], settings: AppSettings, calendar: Calendar = .current) -> Double {
        var total = 0.0
        var weekStart = weekInterval(containing: settings.balanceStartDate, calendar: calendar).start
        let lastWeekStart = weekInterval(containing: date, calendar: calendar).start
        guard weekStart <= lastWeekStart else { return 0 }

        while weekStart <= lastWeekStart {
            let interval = weekInterval(containing: weekStart, calendar: calendar)
            let actual = weekSummary(for: interval, segments: segments)
            let target = targetHours(for: interval, settings: settings, calendar: calendar)
            total += actual - target
            guard let next = calendar.date(byAdding: .weekOfYear, value: 1, to: weekStart) else { break }
            weekStart = next
        }
        return total
    }
}
