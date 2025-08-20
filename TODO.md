# KitchenWise Engineering TODO (Actionable)

A code-first checklist you can execute immediately. Each item includes concrete file paths and function signatures/stubs to implement.

## 0) Project structure (create folders)
- [ ] Create folders under `KitchenWise/`:
  - [ ] `Models/`
  - [ ] `Services/Nutrition/`
  - [ ] `Services/Recipes/`
  - [ ] `Services/Grocery/`
  - [ ] `ViewModels/`
  - [ ] `Views/Onboarding/`
  - [ ] `Views/Dashboard/`
  - [ ] `Views/Meals/`
  - [ ] `Views/RecipeDetail/`
  - [ ] `Views/Grocery/`
  - [ ] `Resources/` (seed JSON)

## 1) Core Models (Swift structs)
- [ ] `Models/UserProfile.swift`
```swift
import Foundation

struct UserProfile: Codable, Equatable {
	var id: UUID = UUID()
	var ageYears: Int
	var sex: Sex
	var heightCm: Int
	var weightKg: Double
	var localeIdentifier: String
}

enum Sex: String, Codable { case male, female, other }
```
- [ ] `Models/ActivityProfile.swift`
```swift
import Foundation

enum SportType: String, Codable { case soccer, running, gym, other }

enum Intensity: String, Codable { case low, moderate, high }

struct ActivityProfile: Codable, Equatable {
	var sport: SportType
	var sessionsPerWeek: Int
	var averageSessionMinutes: Int
	var intensity: Intensity
}
```
- [ ] `Models/Goal.swift`
```swift
import Foundation

enum GoalType: String, Codable { case gain, maintain, lose }

struct Goal: Codable, Equatable {
	var type: GoalType
	var ratePerWeekKg: Double? // optional for MVP
}
```
- [ ] `Models/DietaryPrefs.swift`
```swift
import Foundation

struct DietaryPrefs: Codable, Equatable {
	var allergens: [String]
	var dislikes: [String]
	var dietType: String? // e.g., "vegetarian"
	var budgetTier: String? // e.g., "low", "medium", "high"
	var cookingSkill: String? // e.g., "beginner"
	var timePerMealMinutes: Int?
	var equipment: [String]
}
```
- [ ] `Models/Recipe.swift`
```swift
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
```
- [ ] `Models/MealPlanDay.swift`
```swift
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
```
- [ ] `Models/GroceryItem.swift`
```swift
import Foundation

struct GroceryItem: Codable, Identifiable, Equatable {
	var id: UUID = UUID()
	var ingredient: String
	var quantity: Double
	var unit: String
	var category: String?
	var checked: Bool = false
}
```
- [ ] `Models/NutritionTargets.swift`
```swift
import Foundation

struct NutritionTargets: Codable, Equatable {
	var dailyCalories: Int
	var proteinG: Double
	var carbsG: Double
	var fatG: Double
}
```

## 2) Nutrition Engine (rule-based MVP)
- [ ] `Services/Nutrition/Equations.swift`
```swift
import Foundation

struct Equations {
	static func teenBMR(age: Int, sex: Sex, heightCm: Int, weightKg: Double) -> Double {
		// TODO: WHO/Schofield placeholder; return reasonable default for MVP
		return 22.0 * weightKg + 500.0
	}
	
	static func tdee(bmr: Double, activity: ActivityProfile) -> Double {
		let factor: Double
		switch (activity.intensity, activity.sessionsPerWeek) {
		case (.high, 5...): factor = 1.6
		case (.moderate, 3...): factor = 1.45
		default: factor = 1.35
		}
		return bmr * factor
	}
	
	static func goalAdjustedCalories(tdee: Double, goal: Goal, age: Int) -> Int {
		let surplus: Double
		switch goal.type {
		case .gain: surplus = 0.12 // conservative for minors
		case .maintain: surplus = 0.0
		case .lose: surplus = -0.10
		}
		return Int((tdee * (1.0 + surplus)).rounded())
	}
}
```
- [ ] `Services/Nutrition/Macros.swift`
```swift
import Foundation

struct Macros {
	static func split(calories: Int, weightKg: Double, goal: Goal) -> NutritionTargets {
		let proteinG = max(1.6, min(2.0, 1.8)) * weightKg // clamp and use 1.8 default
		let proteinKcal = Int((proteinG * 4.0).rounded())
		let fatKcalFloor = Int(Double(calories) * 0.22)
		let carbsKcal = max(0, calories - proteinKcal - fatKcalFloor)
		let fatKcal = calories - proteinKcal - carbsKcal
		return NutritionTargets(
			dailyCalories: calories,
			proteinG: proteinG,
			carbsG: Double(carbsKcal) / 4.0,
			fatG: Double(fatKcal) / 9.0
		)
	}
}
```
- [ ] `Services/Nutrition/PersonalizationService.swift`
```swift
import Foundation

final class PersonalizationService {
	func targets(user: UserProfile, activity: ActivityProfile, goal: Goal) -> NutritionTargets {
		let bmr = Equations.teenBMR(age: user.ageYears, sex: user.sex, heightCm: user.heightCm, weightKg: user.weightKg)
		let tdee = Equations.tdee(bmr: bmr, activity: activity)
		let adjusted = Equations.goalAdjustedCalories(tdee: tdee, goal: goal, age: user.ageYears)
		return Macros.split(calories: adjusted, weightKg: user.weightKg, goal: goal)
	}
}
```

## 3) Recipes and Recommendations
- [ ] `Resources/recipes.seed.json` (seed 20–30 recipes)
- [ ] `Services/Recipes/RecipeStore.swift`
```swift
import Foundation

protocol RecipeProviding {
	func allRecipes() -> [Recipe]
	func recipe(withId id: String) -> Recipe?
}

final class RecipeStore: RecipeProviding {
	private var recipes: [Recipe] = []
	
	init() { loadSeed() }
	
	private func loadSeed() {
		guard let url = Bundle.main.url(forResource: "recipes.seed", withExtension: "json") else { return }
		if let data = try? Data(contentsOf: url), let parsed = try? JSONDecoder().decode([Recipe].self, from: data) {
			recipes = parsed
		}
	}
	
	func allRecipes() -> [Recipe] { recipes }
	func recipe(withId id: String) -> Recipe? { recipes.first { $0.id == id } }
}
```
- [ ] `Services/Recipes/RecommendationEngine.swift`
```swift
import Foundation

struct RecommendationInput {
	var targets: NutritionTargets
	var prefs: DietaryPrefs
	var available: [Recipe]
}

final class RecommendationEngine {
	func generateDayPlan(input: RecommendationInput) -> MealPlanDay {
		// TODO: greedy fill by calories and protein; respect basic excludes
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
```

## 4) Grocery List
- [ ] `Services/Grocery/GroceryService.swift`
```swift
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
```

## 5) App State and Routing
- [ ] `Models/AppState.swift`
```swift
import Foundation
import Combine

final class AppState: ObservableObject {
	@Published var hasCompletedOnboarding: Bool = false
}
```
- [ ] Update `KitchenWiseApp.swift` to switch between onboarding and dashboard
```swift
// in body: decide root view
// if appState.hasCompletedOnboarding { DashboardView() } else { OnboardingFlowView() }
```

## 6) ViewModels
- [ ] `ViewModels/OnboardingViewModel.swift`
```swift
import Foundation

final class OnboardingViewModel: ObservableObject {
	@Published var user = UserProfile(ageYears: 0, sex: .other, heightCm: 0, weightKg: 0, localeIdentifier: Locale.current.identifier)
	@Published var activity = ActivityProfile(sport: .soccer, sessionsPerWeek: 0, averageSessionMinutes: 0, intensity: .moderate)
	@Published var goal = Goal(type: .maintain, ratePerWeekKg: nil)
	@Published var prefs = DietaryPrefs(allergens: [], dislikes: [], dietType: nil, budgetTier: nil, cookingSkill: nil, timePerMealMinutes: nil, equipment: [])
}
```
- [ ] `ViewModels/DashboardViewModel.swift`
```swift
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
```

## 7) Views (SwiftUI stubs)
- [ ] `Views/Onboarding/OnboardingFlowView.swift`
```swift
import SwiftUI

struct OnboardingFlowView: View {
	@StateObject private var vm = OnboardingViewModel()
	var body: some View {
		NavigationStack {
			List {
				NavigationLink("Demographics") { DemographicsStepView(vm: vm) }
				NavigationLink("Activity") { ActivityStepView(vm: vm) }
				NavigationLink("Goal") { GoalStepView(vm: vm) }
				NavigationLink("Preferences") { DietaryPrefsStepView(vm: vm) }
				NavigationLink("Review") { ReviewStepView(vm: vm) }
			}
			.navigationTitle("Onboarding")
		}
	}
}
```
- [ ] `Views/Onboarding/DemographicsStepView.swift`
```swift
import SwiftUI

struct DemographicsStepView: View {
	@ObservedObject var vm: OnboardingViewModel
	var body: some View { Form { TextField("Age", value: $vm.user.ageYears, format: .number) } }
}
```
- [ ] `Views/Onboarding/ActivityStepView.swift`
```swift
import SwiftUI

struct ActivityStepView: View {
	@ObservedObject var vm: OnboardingViewModel
	var body: some View { Form { Stepper("Sessions/week: \(vm.activity.sessionsPerWeek)", value: $vm.activity.sessionsPerWeek, in: 0...14) } }
}
```
- [ ] `Views/Onboarding/GoalStepView.swift`
```swift
import SwiftUI

struct GoalStepView: View {
	@ObservedObject var vm: OnboardingViewModel
	var body: some View { Form { Picker("Goal", selection: $vm.goal.type) { Text("Gain").tag(GoalType.gain); Text("Maintain").tag(GoalType.maintain); Text("Lose").tag(GoalType.lose) } } }
}
```
- [ ] `Views/Onboarding/DietaryPrefsStepView.swift`
```swift
import SwiftUI

struct DietaryPrefsStepView: View {
	@ObservedObject var vm: OnboardingViewModel
	var body: some View { Form { TextField("Allergens (comma)", text: .constant(vm.prefs.allergens.joined(separator: ", "))) } }
}
```
- [ ] `Views/Onboarding/ReviewStepView.swift`
```swift
import SwiftUI

struct ReviewStepView: View {
	@ObservedObject var vm: OnboardingViewModel
	var body: some View { VStack { Text("Review & Start"); Button("Finish") { /* set AppState.hasCompletedOnboarding = true */ } } }
}
```
- [ ] `Views/Dashboard/DashboardView.swift`
```swift
import SwiftUI

struct DashboardView: View {
	@StateObject private var vm = DashboardViewModel()
	var body: some View {
		VStack {
			if let t = vm.targets { Text("Calories: \(t.dailyCalories)") }
			if let day = vm.today { List(day.meals, id: \.recipeId) { Text($0.recipeId) } }
		}
		.padding()
	}
}
```
- [ ] `Views/Meals/MealRecommendationsView.swift`
```swift
import SwiftUI

struct MealRecommendationsView: View {
	let recipes: [Recipe]
	var body: some View { List(recipes) { Text($0.title) } }
}
```
- [ ] `Views/RecipeDetail/RecipeDetailView.swift`
```swift
import SwiftUI

struct RecipeDetailView: View {
	let recipe: Recipe
	var body: some View { List { Text("Protein: \(recipe.nutrition.proteinG, specifier: "%.0f") g") } }
}
```
- [ ] `Views/Grocery/GroceryListView.swift`
```swift
import SwiftUI

struct GroceryListView: View {
	let items: [GroceryItem]
	var body: some View { List(items) { Text($0.ingredient) } }
}
```

## 8) Seed example for acceptance (teen athlete)
- [ ] Add a small dev-only bootstrap in `KitchenWiseApp.swift` to load:
```swift
// Example profile: 15y, 65kg, soccer 5x/week, gain
// Use DashboardViewModel.load(...) to populate targets and day plan
```

## 9) Unit Tests (add test target)
- [ ] Create test target "KitchenWiseTests"
- [ ] `EquationsTests.swift`: verify `goalAdjustedCalories` behavior
- [ ] `MacrosTests.swift`: protein floor and fat floor respected
- [ ] `RecommendationEngineTests.swift`: returns at least 3 meals and totals within rough bounds

## 10) Definition of Done for MVP (code)
- [ ] App launches to `OnboardingFlowView` on first run, then `DashboardView`
- [ ] Personalization pipeline produces `NutritionTargets` and a `MealPlanDay`
- [ ] Grocery list generates items from the plan
- [ ] All views compile and run on device/simulator
- [ ] Basic tests pass locally 