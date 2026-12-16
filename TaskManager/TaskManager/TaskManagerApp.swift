import SwiftUI      //its Provides the framework for building the application's user interface.
import SwiftData    // its provides a database functionalitys

@main
struct TaskManagerApp: App{    //The App protocol defines the structure and behavior of a SwiftUI application.
    var body: some Scene{    //Scene represents a portion of the application's user interface and lifecycle.
        
        
        //WindowGroup creates a group of application windows. it provides the main application window. On platforms that support multiple windows, it can support multiple instances.
        
        
        
        WindowGroup{
            ContentView()
        }
        .modelContainer(for: TaskItem.self)     //A ModelContainer manages the persistent storage for your SwiftData models.
    }
}

