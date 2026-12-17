import SwiftData
import SwiftUI

struct ContentView: View {
    
    @Environment(\.modelContext) private var modelContext
    
    @Query
    private var item: [Item]
    
    @State
    private var itemName = ""
    @State private var dateOfBirth: Date? = nil
    
    private var perfectedName: String {
        itemName.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    private var isNameValid: Bool {
        guard perfectedName.count >= 3 else {
            return false
        }
        
        return perfectedName.allSatisfy  {
            $0.isLetter || $0.isWhitespace || $0 == "-"
        }
    }
    
    private var namevalid: String? {
        if perfectedName.isEmpty {
            return "Name Must Should enter"
        }
        if perfectedName.count < 3 {
            return "invalid name"
        }
        if !perfectedName.allSatisfy({
            $0.isLetter || $0.isWhitespace || $0 == "-"
        })
        {
            return "invalid name"
        }
        return nil
    }
        private var isFormvalid: Bool {
            guard let date = dateOfBirth else {
                return false
            }
            return isNameValid && date <= Date()
        }
        
        var body: some View {
            NavigationSplitView {
                VStack(spacing: 15) {
                    TextField("Entet ur Good name", text:  $itemName)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal)
                    if !itemName.isEmpty, let message = namevalid {
                        Text(message)
                            .foregroundStyle(.blue)
                            .font(.caption)
                    }
                 
                    DatePicker("Date of Birth", selection: Binding(
                        get: {
                            dateOfBirth ?? Date()
                        },
                        set: {
                            dateOfBirth = $0}),
                               in:...Date(),displayedComponents: .date).padding(.horizontal)
                    if dateOfBirth == nil {
                        Text("Select  ur date of birth").foregroundStyle(.red).font(.caption)
                    }
                    
                    Button(action: addItem) {
                        Label("Add data",systemImage: "plus")
                        
                    }
                    .disabled(!isFormvalid)
                    
                    List {
                        ForEach()
                    }
                }
            } detail: <#() -> Detail#>/
        }
    }

