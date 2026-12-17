import Foundation
import SwiftData

@Model
final class Item{
    var tilte: String
    var timestamp: Date
    var dateOfBirth: Date?
    
    init(tilte: String, timestamp: Date, dateOfBirth: Date? = nil) {
        self.tilte = tilte
        self.timestamp = timestamp
        self.dateOfBirth = dateOfBirth
    }
}
