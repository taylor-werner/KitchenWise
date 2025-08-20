import SwiftUI

struct ReviewStepView: View {
    @ObservedObject var vm: OnboardingViewModel
    @EnvironmentObject var appState: AppState
    var body: some View {
        VStack(spacing: 12) {
            Text("Review & Start").font(.headline)
            Text("You can edit these later in Settings.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Button("Finish") {
                appState.userProfile = vm.user
                appState.activityProfile = vm.activity
                appState.goal = vm.goal
                appState.dietaryPrefs = vm.prefs
                appState.hasCompletedOnboarding = true
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
} 