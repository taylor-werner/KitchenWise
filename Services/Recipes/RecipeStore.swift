import Foundation

protocol RecipeProviding {
	func allRecipes() -> [Recipe]
	func recipe(withId id: String) -> Recipe?
}

final class RecipeStore: RecipeProviding {
	private var recipes: [Recipe] = []
	
	init() { loadSeed() }
	
	private func loadSeed() {
		if let url = Bundle.main.url(forResource: "recipes.seed", withExtension: "json"),
		   let data = try? Data(contentsOf: url),
		   let parsed = try? JSONDecoder().decode([Recipe].self, from: data) {
			recipes = parsed
			return
		}
		// Fallback hardcoded seed
		recipes = [
			Recipe(
				id: "oats-banana-protein",
				title: "Protein Oats with Banana",
				ingredients: [
					Ingredient(name: "Rolled oats", quantity: 80, unit: "g", category: "Grains"),
					Ingredient(name: "Milk", quantity: 250, unit: "ml", category: "Dairy"),
					Ingredient(name: "Whey protein", quantity: 30, unit: "g", category: "Supplements"),
					Ingredient(name: "Banana", quantity: 1, unit: "pcs", category: "Fruit")
				],
				steps: ["Cook oats in milk.", "Stir in protein.", "Top with sliced banana."],
				nutrition: Nutrition(calories: 620, proteinG: 38, carbsG: 85, fatG: 15),
				tags: ["breakfast", "high-protein"],
				prepMinutes: 10
			),
			Recipe(
				id: "chicken-rice-bowl",
				title: "Chicken Rice Bowl",
				ingredients: [
					Ingredient(name: "Chicken breast", quantity: 160, unit: "g", category: "Meat"),
					Ingredient(name: "Rice (cooked)", quantity: 250, unit: "g", category: "Grains"),
					Ingredient(name: "Olive oil", quantity: 10, unit: "ml", category: "Oil"),
					Ingredient(name: "Mixed vegetables", quantity: 150, unit: "g", category: "Veg")
				],
				steps: ["Cook chicken in oil.", "Serve over rice with vegetables."],
				nutrition: Nutrition(calories: 700, proteinG: 55, carbsG: 80, fatG: 18),
				tags: ["lunch", "balanced"],
				prepMinutes: 20
			),
			Recipe(
				id: "yogurt-berries-granola",
				title: "Greek Yogurt with Berries & Granola",
				ingredients: [
					Ingredient(name: "Greek yogurt", quantity: 200, unit: "g", category: "Dairy"),
					Ingredient(name: "Mixed berries", quantity: 100, unit: "g", category: "Fruit"),
					Ingredient(name: "Granola", quantity: 40, unit: "g", category: "Grains")
				],
				steps: ["Mix all ingredients in a bowl."],
				nutrition: Nutrition(calories: 420, proteinG: 24, carbsG: 50, fatG: 12),
				tags: ["snack", "quick"],
				prepMinutes: 5
			)
		]
	}
	
	func allRecipes() -> [Recipe] { recipes }
	func recipe(withId id: String) -> Recipe? { recipes.first { $0.id == id } }
} 