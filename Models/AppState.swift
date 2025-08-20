import Foundation
import Combine

final class AppState: ObservableObject {
	@Published var hasCompletedOnboarding: Bool = false
	@Published var userProfile: UserProfile? = nil
	@Published var activityProfile: ActivityProfile? = nil
	@Published var goal: Goal? = nil
	@Published var dietaryPrefs: DietaryPrefs? = nil
} 