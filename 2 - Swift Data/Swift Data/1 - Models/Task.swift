import Foundation
import SwiftData

@Model
final class Task: Identifiable {
    var id: UUID = UUID()
    var title: String
    var isDone: Bool = false
    var creationDate: Date = Date()
    
    init(title: String) {
        self.title = title
    }
}
