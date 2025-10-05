import Foundation

@MainActor public protocol DynamicProperty: Sendable {
    mutating func update()
}

extension View {
    func setupDynamicProperty(node: Node) {
        for (_, value) in Mirror(reflecting: self).children {
            if var dynamicProperty = value as? (any DynamicProperty) {
                Task { @MainActor in
                    dynamicProperty.update()
                }
            }
        }
    }
}