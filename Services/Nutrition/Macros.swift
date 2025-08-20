import Foundation

struct Macros {
	static func split(calories: Int, weightKg: Double, goal: Goal) -> NutritionTargets {
		let proteinG = max(1.6, min(2.0, 1.8)) * weightKg // default 1.8 g/kg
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