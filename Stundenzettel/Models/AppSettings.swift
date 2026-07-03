import Foundation
import SwiftData

/// Es existiert genau ein AppSettings-Datensatz pro Nutzer (siehe SettingsView,
/// die ihn bei Bedarf einmalig anlegt).
@Model
final class AppSettings {
    var weeklyTargetHours: Double
    var workdaysRawValues: [Int]
    var balanceStartDate: Date

    init(
        weeklyTargetHours: Double = 38.5,
        workdays: Set<Weekday> = Weekday.defaultWorkdays,
        balanceStartDate: Date = .now
    ) {
        self.weeklyTargetHours = weeklyTargetHours
        self.workdaysRawValues = workdays.map(\.rawValue).sorted()
        self.balanceStartDate = balanceStartDate
    }

    var workdays: Set<Weekday> {
        get { Set(workdaysRawValues.compactMap(Weekday.init(rawValue:))) }
        set { workdaysRawValues = newValue.map(\.rawValue).sorted() }
    }
}
