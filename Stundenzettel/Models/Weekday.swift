import Foundation

/// Bildet Calendar.component(.weekday, from:) ab (1 = Sonntag ... 7 = Samstag),
/// wird aber in der UI immer Montag-zuerst dargestellt.
enum Weekday: Int, CaseIterable, Codable, Identifiable {
    case sunday = 1
    case monday = 2
    case tuesday = 3
    case wednesday = 4
    case thursday = 5
    case friday = 6
    case saturday = 7

    var id: Int { rawValue }

    var shortLabel: String {
        switch self {
        case .monday: return "M"
        case .tuesday: return "D"
        case .wednesday: return "M"
        case .thursday: return "D"
        case .friday: return "F"
        case .saturday: return "S"
        case .sunday: return "S"
        }
    }

    static var mondayToSunday: [Weekday] {
        [.monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday]
    }

    static var defaultWorkdays: Set<Weekday> {
        [.monday, .tuesday, .wednesday, .thursday, .friday]
    }
}
