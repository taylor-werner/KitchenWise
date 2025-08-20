import Foundation

struct RecommendationInput {
	var targets: NutritionTargets
	var prefs: DietaryPrefs
	var available: [Recipe]
}

final class RecommendationEngine {
	func generateDayPlan(input: RecommendationInput) -> MealPlanDay {
		// TODO: Improve with constraints; placeholder: pick first 3
		let today = Date()
		let chosen = Array(input.available.prefix(3)).map { MealRef(recipeId: $0.id, servings: 1.0) }
		let totals = Totals(
			calories: chosen.compactMap { id in input.available.first { $0.id == id.recipeId }?.nutrition.calories }.reduce(0, +),
			proteinG: chosen.compactMap { id in input.available.first { $0.id == id.recipeId }?.nutrition.proteinG }.reduce(0, +),
			carbsG: chosen.compactMap { id in input.available.first { $0.id == id.recipeId }?.nutrition.carbsG }.reduce(0, +),
			fatG: chosen.compactMap { id in input.available.first { $0.id == id.recipeId }?.nutrition.fatG }.reduce(0, +)
		)
		return MealPlanDay(date: today, meals: chosen, totals: totals)
	}
} 