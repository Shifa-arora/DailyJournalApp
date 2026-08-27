import Foundation

struct JournalEntry: Identifiable, Codable {
    var id = UUID()
    var text: String
    var date: Date
}
