import Foundation
import SwiftData

@Model
final class Item {

    var title: String
    var timestamp: Date
    var dateOfBirth: Date?
    
    
    init(title: String, timestamp: Date, dateOfBirth: Date) {
        self.title = title
        self.timestamp = timestamp
        self.dateOfBirth = dateOfBirth
    }
}
