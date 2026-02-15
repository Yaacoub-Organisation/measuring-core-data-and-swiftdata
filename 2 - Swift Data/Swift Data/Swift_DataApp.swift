import SwiftUI
import SwiftData

@main
struct Swift_DataApp: App {
    var body: some Scene {
        WindowGroup {
//            TaskListView(viewModel: TaskListViewModel(context: PersistenceController.shared.container.mainContext))
            TaskListView(viewModel: TaskListViewModel(context: PersistenceController.preview.container.mainContext))
        }
    }
}
