import SwiftTUI
import Foundation

@MainActor @propertyWrapper struct StringStateValue: DynamicProperty {
 private var value: String
  
  init(value: String = "") {
    self.value = value
  }
  
  var wrappedValue: String {
    self.value
  }

  mutating func update() {
    print("hello")
  }
}

struct ToDoView: View {
    let toDo: ToDo
    let onDelete: () -> Void

    @State var deleting = false 
    @StringStateValue var value: String

    var body: some View {
        HStack {
            if deleting {
                Text("[x]")
                Text(toDo.text).strikethrough()
            } else {
                Button("[ ]", action: delete)
                Text(toDo.text)
            }
        }
        
    }

    private func delete() {
        deleting = true 
        DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(500)) {
            onDelete()
        }
    }
}
