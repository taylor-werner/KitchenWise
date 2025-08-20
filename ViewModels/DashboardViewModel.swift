import Foundation

final class DashboardViewModel: ObservableObject {
	private let personalization = PersonalizationService()
	private let recipes: RecipeProviding
	
	@Published var targets: NutritionTargets?
	@Published var today: MealPlanDay?
	
	init(recipes: RecipeProviding = RecipeStore()) {
		self.recipes = recipes
	}
	
	func load(user: UserProfile, activity: ActivityProfile, goal: Goal, prefs: DietaryPrefs) {
		let t = personalization.targets(user: user, activity: activity, goal: goal)
		let engine = RecommendationEngine()
		let input = RecommendationInput(targets: t, prefs: prefs, available: recipes.allRecipes())
		self.targets = t
		self.today = engine.generateDayPlan(input: input)
	}
} 