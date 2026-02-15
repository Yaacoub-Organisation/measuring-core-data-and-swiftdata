import CoreData
import SwiftUI

@main
struct Core_DataApp: App {
    var body: some Scene {
        WindowGroup {
//            TaskListView(viewModel: TaskListViewModel(context: PersistenceController.shared.container.viewContext))
            TaskListView(viewModel: TaskListViewModel(context: PersistenceController.preview.container.viewContext))
        }
    }
}
