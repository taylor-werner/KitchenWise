import Foundation

final class OnboardingViewModel: ObservableObject {
	@Published var user = UserProfile(ageYears: 0, sex: .other, heightCm: 0, weightKg: 0, localeIdentifier: Locale.current.identifier)
	@Published var activity = ActivityProfile(sport: .soccer, sessionsPerWeek: 0, averageSessionMinutes: 0, intensity: .moderate)
	@Published var goal = Goal(type: .maintain, ratePerWeekKg: nil)
	@Published var prefs = DietaryPrefs(allergens: [], dislikes: [], dietType: nil, budgetTier: nil, cookingSkill: nil, timePerMealMinutes: nil, equipment: [])
} 