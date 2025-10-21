import Foundation
import SwiftData

enum PrayerType: String, Codable {
    case oneTime = "one_time"
    case recurring = "recurring"
}

enum RecurrenceFrequency: String, Codable {
    case daily = "daily"
    case weekly = "weekly"
    case monthly = "monthly"
}

@Model
final class Prayer {
    var id: UUID
    var title: String
    var details: String
    var dateCreated: Date
    var isAnswered: Bool
    var dateAnswered: Date?
    var category: String
    var prayerType: PrayerType
    var recurrenceFrequency: RecurrenceFrequency?

    init(title: String, details: String = "", category: String = "General", prayerType: PrayerType = .oneTime, recurrenceFrequency: RecurrenceFrequency? = nil) {
        self.id = UUID()
        self.title = title
        self.details = details
        self.dateCreated = Date()
        self.isAnswered = false
        self.dateAnswered = nil
        self.category = category
        self.prayerType = prayerType
        self.recurrenceFrequency = recurrenceFrequency
    }
}
