import Foundation

struct DietaryPrefs: Codable, Equatable {
    var allergens: [String]
    var dislikes: [String]
    var dietType: String?
    var budgetTier: String?
    var cookingSkill: String?
    var timePerMealMinutes: Int?
    var equipment: [String]
} 