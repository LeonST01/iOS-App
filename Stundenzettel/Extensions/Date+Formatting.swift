import Foundation

extension Date {
    var weekdayLabel: String {
        Self.weekdayFormatter.string(from: self)
    }

    var dayMonthLabel: String {
        Self.dayMonthFormatter.string(from: self)
    }

    var timeLabel: String {
        Self.timeFormatter.string(from: self)
    }

    private static let weekdayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "de_DE")
        formatter.setLocalizedDateFormatFromTemplate("EEEE")
        return formatter
    }()

    private static let dayMonthFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "de_DE")
        formatter.setLocalizedDateFormatFromTemplate("d. MMMM")
        return formatter
    }()

    private static let timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "de_DE")
        formatter.dateStyle = .none
        formatter.timeStyle = .short
        return formatter
    }()
}

extension Double {
    /// Vorzeichenbehaftete Anzeige für Salden, z.B. "+4,2 h" oder "−1,0 h".
    var hoursLabel: String {
        let sign = self < -0.001 ? "\u{2212}" : (self > 0.001 ? "+" : "")
        return String(format: "%@%.1f h", sign, abs(self))
    }

    /// Neutrale Anzeige für absolute Dauern, z.B. "8,25 h".
    var plainHoursLabel: String {
        String(format: "%.2f h", self)
    }
}
