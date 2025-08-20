import SwiftUI

struct DietaryPrefsStepView: View {
    @ObservedObject var vm: OnboardingViewModel
    @State private var allergensText: String = ""
    @State private var dislikesText: String = ""
    var body: some View {
        Form {
            Section("Diet Type") {
                TextField("Diet Type (optional)", text: Binding(
                    get: { vm.prefs.dietType ?? "" },
                    set: { vm.prefs.dietType = $0.isEmpty ? nil : $0 }
                ))
            }
            Section("Allergens & Dislikes") {
                TextField("Allergens (comma separated)", text: Binding(
                    get: { vm.prefs.allergens.joined(separator: ", ") },
                    set: { vm.prefs.allergens = $0.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) } }
                ))
                TextField("Dislikes (comma separated)", text: Binding(
                    get: { vm.prefs.dislikes.joined(separator: ", ") },
                    set: { vm.prefs.dislikes = $0.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) } }
                ))
            }
            Section("Lifestyle") {
                TextField("Budget (low/medium/high)", text: Binding(
                    get: { vm.prefs.budgetTier ?? "" },
                    set: { vm.prefs.budgetTier = $0.isEmpty ? nil : $0 }
                ))
                TextField("Cooking skill (beginner/intermediate/advanced)", text: Binding(
                    get: { vm.prefs.cookingSkill ?? "" },
                    set: { vm.prefs.cookingSkill = $0.isEmpty ? nil : $0 }
                ))
                Stepper("Time per meal: \(vm.prefs.timePerMealMinutes ?? 0) min", value: Binding(
                    get: { vm.prefs.timePerMealMinutes ?? 0 },
                    set: { vm.prefs.timePerMealMinutes = $0 }
                ), in: 0...120)
            }
        }
        .navigationTitle("Preferences")
    }
} 