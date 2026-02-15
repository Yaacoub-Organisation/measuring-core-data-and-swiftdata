import Combine
import CoreData
import Foundation

@MainActor
final class TaskListViewModel: ObservableObject {
    private let context: NSManagedObjectContext
    
    @Published private(set) var tasks: [Task] = []
    @Published var taskTitle: String = ""
    
    init(context: NSManagedObjectContext) {
        self.context = context
        fetchTasks()
    }
    
    func addTask() {
        guard !taskTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        let task = Task(context: context)
        task.title = taskTitle
        taskTitle = ""
        saveTasks()
    }
    
    func deleteTask(_ indexSet: IndexSet) {
        for index in indexSet {
            context.delete(tasks[index])
        }
        saveTasks()
    }

    func fetchTasks() {
        let request = NSFetchRequest<Task>(entityName: "Task")
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Task.creationDate, ascending: true)]
        do {
            tasks = try context.fetch(request)
        } catch let error {
            fatalError("Error fetching tasks: \(error)")
        }
    }
    
    func saveTasks() {
        do {
            try context.save()
            fetchTasks()
        } catch let error {
            fatalError("Error saving tasks: \(error)")
        }
    }
    
    func toggleTask(_ id: UUID) {
        guard let index = tasks.firstIndex(where: { $0.id == id }) else { return }
        tasks[index].isDone.toggle()
        saveTasks()
    }
}
