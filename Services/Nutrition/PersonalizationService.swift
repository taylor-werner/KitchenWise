import Foundation

final class PersonalizationService {
	func targets(user: UserProfile, activity: ActivityProfile, goal: Goal) -> NutritionTargets {
		let bmr = Equations.teenBMR(age: user.ageYears, sex: user.sex, heightCm: user.heightCm, weightKg: user.weightKg)
		let tdee = Equations.tdee(bmr: bmr, activity: activity)
		let adjusted = Equations.goalAdjustedCalories(tdee: tdee, goal: goal, age: user.ageYears)
		return Macros.split(calories: adjusted, weightKg: user.weightKg, goal: goal)
	}
} 