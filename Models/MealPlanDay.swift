import Foundation

struct MealRef: Codable, Equatable {
    var recipeId: String
    var servings: Double
}

struct Totals: Codable, Equatable {
    var calories: Int
    var proteinG: Double
    var carbsG: Double
    var fatG: Double
}

struct MealPlanDay: Codable, Equatable {
    var date: Date
    var meals: [MealRef]
    var totals: Totals
} 