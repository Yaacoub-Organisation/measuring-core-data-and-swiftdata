import SwiftUI

@main
struct No_PersistenceApp: App {
    var body: some Scene {
        WindowGroup {
            TaskListView(viewModel: TaskListViewModel())
        }
    }
}
