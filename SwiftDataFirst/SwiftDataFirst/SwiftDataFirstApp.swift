import SwiftUI
import SwiftData

@main
struct SwiftDataFirstApp: App {

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Item.self)
    }
}
