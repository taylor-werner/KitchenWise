import Foundation

final class GroceryService {
	func items(for plan: MealPlanDay, recipes: [Recipe]) -> [GroceryItem] {
		var list: [GroceryItem] = []
		for ref in plan.meals {
			guard let recipe = recipes.first(where: { $0.id == ref.recipeId }) else { continue }
			for ing in recipe.ingredients {
				let scaledQty = ing.quantity * ref.servings
				list.append(GroceryItem(ingredient: ing.name, quantity: scaledQty, unit: ing.unit, category: ing.category))
			}
		}
		return list
	}
} 