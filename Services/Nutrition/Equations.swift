import Foundation

struct Equations {
	static func teenBMR(age: Int, sex: Sex, heightCm: Int, weightKg: Double) -> Double {
		// Placeholder WHO/Schofield-like conservative estimate for MVP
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