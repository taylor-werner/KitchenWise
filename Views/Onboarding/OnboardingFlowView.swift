import SwiftUI

struct OnboardingFlowView: View {
    @StateObject private var vm = OnboardingViewModel()
    var body: some View {
        NavigationStack {
            List {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Welcome to KitchenWise")
                        .font(.title2)
                        .fontWeight(.semibold)
                    Text("Tell us a bit about you so we can personalize your meals.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 8)

                Section("Get Started") {
                    NavigationLink {
                        DemographicsStepView(vm: vm)
                    } label: {
                        Label("Demographics", systemImage: "person.text.rectangle")
                    }
                    NavigationLink {
                        ActivityStepView(vm: vm)
                    } label: {
                        Label("Activity", systemImage: "figure.soccer")
                    }
                    NavigationLink {
                        GoalStepView(vm: vm)
                    } label: {
                        Label("Goal", systemImage: "target")
                    }
                    NavigationLink {
                        DietaryPrefsStepView(vm: vm)
                    } label: {
                        Label("Preferences", systemImage: "slider.horizontal.3")
                    }
                    NavigationLink {
                        ReviewStepView(vm: vm)
                    } label: {
                        Label("Review", systemImage: "checkmark.seal")
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Onboarding")
        }
    }
} 