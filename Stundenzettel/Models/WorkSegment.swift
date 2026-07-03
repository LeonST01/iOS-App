import Foundation
import SwiftData

@Model
final class WorkSegment {
    var date: Date
    var start: Date
    var end: Date
    var breakMinutes: Int
    var note: String?

    init(date: Date, start: Date, end: Date, breakMinutes: Int = 0, note: String? = nil) {
        self.date = date
        self.start = start
        self.end = end
        self.breakMinutes = breakMinutes
        self.note = note
    }

    var durationHours: Double {
        let raw = end.timeIntervalSince(start) - Double(breakMinutes * 60)
        return max(0, raw / 3600)
    }
}
