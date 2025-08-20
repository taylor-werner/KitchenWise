import Foundation

struct Nutrition: Codable, Equatable {
    var calories: Int
    var proteinG: Double
    var carbsG: Double
    var fatG: Double
}

struct Ingredient: Codable, Equatable {
    var name: String
    var quantity: Double
    var unit: String
    var category: String?
}

struct Recipe: Codable, Identifiable, Equatable {
    var id: String
    var title: String
    var ingredients: [Ingredient]
    var steps: [String]
    var nutrition: Nutrition
    var tags: [String]
    var prepMinutes: Int
} 