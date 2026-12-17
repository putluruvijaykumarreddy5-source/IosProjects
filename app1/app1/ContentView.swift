
import SwiftUI
import SwiftData

struct ContentView: View {

    @Environment(\.modelContext) private var modelContext

    @Query private var items: [Item]

    @State private var itemName = ""
    @State private var dateOfBirth: Date? = nil


    private var trimmedName: String {
        itemName.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var isNameValid: Bool {
        guard trimmedName.count >= 3 else {
            return false
        }
        return trimmedName.allSatisfy {
            $0.isLetter || $0.isWhitespace || $0 == "-"
        }
    }

    private var nameValidationMessage: String? {

        if trimmedName.isEmpty {
            return "name mandataory"
        }
        if trimmedName.count < 3 {
            return "name must conatin 3 characters."
        }

        if !trimmedName.allSatisfy({
            $0.isLetter || $0.isWhitespace || $0 == "-"
        }) {
            return "invalid name"
        }
        return nil
    }

    private var isFormValid: Bool {

        guard let dob = dateOfBirth else {
            return false
        }

        return isNameValid && dob <= Date()
    }

    var body: some View {
        
        NavigationSplitView {
            VStack(spacing: 16) {
                TextField("Enter your name", text: $itemName)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                if !itemName.isEmpty,
                   let message = nameValidationMessage {
                    
                    Text(message)
                        .foregroundStyle(.red)
                        .font(.caption)
                }
                DatePicker(
                    "Date of Birth",
                    selection: Binding(
                        get: { dateOfBirth ?? Date() },
                        set: { dateOfBirth = $0 }
                    ),in: ...Date(),displayedComponents: .date)
                .padding(.horizontal)
                
                
                
                Button(action: addItem) {
                    Label("Add", systemImage: "plus")
                }
                .disabled(!isFormValid)
                
                
                
                List {
                    ForEach(items) { item in
                        
                        NavigationLink {
                            VStack(spacing: 12) {
                                Text(item.title)
                                    .font(.title)
                                if let dob = item.dateOfBirth {
                                    Text("DOB: \(dob.formatted(date: .long, time: .omitted))")
                                }
                                Text("Created: \(item.timestamp.formatted(date: .abbreviated, time: .shortened))")
                            }
                        }
                        label: {
                            
                            VStack(alignment: .leading, spacing: 5) {
                                
                                Text(item.title)
                                    .font(.headline)
                                
                                if let dob = item.dateOfBirth {
                                    Text("DOB: \(dob.formatted(date: .abbreviated, time: .omitted))")
                                        .font(.caption)
                                }
                            }
                        }
                    }
                    .onDelete(perform: deleteItems)
                }
            }
            .navigationTitle("names")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
            }
            
        } detail: {
            
            Text("Select an item")
        }
    }
    private func addItem() {

        guard isNameValid,
              let selectedDOB = dateOfBirth,
              selectedDOB <= Date() else {
            return
        }
        withAnimation {
            let newItem = Item(
                title: trimmedName,
                timestamp: Date(),
                dateOfBirth: selectedDOB)
            modelContext.insert(newItem)
        }
        itemName = ""
        dateOfBirth = nil
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}

