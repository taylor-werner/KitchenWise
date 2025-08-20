import Foundation

struct GroceryItem: Codable, Identifiable, Equatable {
    var id: UUID = UUID()
    var ingredient: String
    var quantity: Double
    var unit: String
    var category: String?
    var checked: Bool = false
} 