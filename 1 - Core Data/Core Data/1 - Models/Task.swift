import CoreData
import Foundation

@objc(Task)
final class Task: NSManagedObject, Identifiable {
    @NSManaged var id: UUID
    @NSManaged var title: String
    @NSManaged var isDone: Bool
    @NSManaged var creationDate: Date

    override func awakeFromInsert() {
        super.awakeFromInsert()
        self.id = UUID()
        self.isDone = false
        self.creationDate = Date()
    }
}
