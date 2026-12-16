import SwiftUI
import SwiftData

struct ContentView: View {

    @Environment(\.modelContext) private var modelContext

    @Query(sort: \Item.timestamp, order: .reverse)
    private var items: [Item]

    var body: some View {

        VStack {

            Button("Add Item") {
                addItem()
            }
            .buttonStyle(.borderedProminent)

            Text("Total Items: \(items.count)")
                .padding()

            List {
                ForEach(items) { item in
                    Text(item.timestamp.formatted(
                        date: .numeric,
                        time: .standard
                    ))
                }
            }
        }
    }

    private func addItem() {

        let newItem = Item()

        modelContext.insert(newItem)

        do {
            try modelContext.save()
            print("Item inserted successfully!")
        } catch {
            print("Insert failed: \(error.localizedDescription)")
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
