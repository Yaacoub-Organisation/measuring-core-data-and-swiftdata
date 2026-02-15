import SwiftData
import SwiftUI

struct TaskListView: View {
    @StateObject private var viewModel: TaskListViewModel
    
    init(viewModel: TaskListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    TextField("Enter a new task…", text: $viewModel.taskTitle)
                        .textFieldStyle(.roundedBorder)
                        .padding(.trailing)
                    Button("Add", action: viewModel.addTask)
                        .buttonStyle(.borderedProminent)
                }
                .padding()
                
                List {
                    ForEach(viewModel.tasks) { task in
                        Button {
                            viewModel.toggleTask(task.id)
                        } label: {
                            HStack {
                                Text(task.title)
                                Spacer()
                                Text(task.isDone ? "✓" : "○")
                            }
                        }
                    }
                    .onDelete(perform: viewModel.deleteTask)
                }
                .listStyle(.plain)
                .scrollDismissesKeyboard(.immediately)
            }
            .navigationTitle("Tasks")
        }
    }
}

#Preview {
    TaskListView(viewModel: TaskListViewModel(context: PersistenceController.preview.container.mainContext))
}
