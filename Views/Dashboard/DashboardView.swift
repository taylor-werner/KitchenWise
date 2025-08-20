import SwiftUI

struct DashboardView: View {
    @StateObject private var vm = DashboardViewModel()
    @EnvironmentObject var appState: AppState
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    // Targets summary card
                    if let t = vm.targets {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Today’s Targets").font(.headline)
                            HStack(spacing: 16) {
                                Label("\(t.dailyCalories) kcal", systemImage: "flame")
                                Label("\(Int(t.proteinG)) g protein", systemImage: "bolt")
                                Label("\(Int(t.carbsG)) g carbs", systemImage: "leaf")
                                Label("\(Int(t.fatG)) g fat", systemImage: "drop")
                            }
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(.thinMaterial)
                        .cornerRadius(12)
                    }

                    // Meals list preview
                    if let day = vm.today {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Today’s Meals").font(.headline)
                            ForEach(day.meals, id: \.recipeId) { ref in
                                NavigationLink {
                                    if let recipe = RecipeStore().recipe(withId: ref.recipeId) {
                                        RecipeDetailView(recipe: recipe)
                                    } else {
                                        Text(ref.recipeId)
                                    }
                                } label: {
                                    MealRow(recipeId: ref.recipeId)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(.thinMaterial)
                        .cornerRadius(12)
                    }

                    // Dev: load example
                    if vm.targets == nil || vm.today == nil {
                        Button("Load Example Plan") {
                            let user = UserProfile(ageYears: 15, sex: .male, heightCm: 170, weightKg: 65, localeIdentifier: Locale.current.identifier)
                            let activity = ActivityProfile(sport: .soccer, sessionsPerWeek: 5, averageSessionMinutes: 90, intensity: .high)
                            let goal = Goal(type: .gain, ratePerWeekKg: 0.25)
                            let prefs = DietaryPrefs(allergens: [], dislikes: [], dietType: nil, budgetTier: nil, cookingSkill: nil, timePerMealMinutes: nil, equipment: [])
                            vm.load(user: user, activity: activity, goal: goal, prefs: prefs)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
                .padding()
            }
            .navigationTitle("KitchenWise")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    ProfileButton()
                }
            }
        }
        .onAppear {
            if let u = appState.userProfile,
               let a = appState.activityProfile,
               let g = appState.goal,
               let p = appState.dietaryPrefs {
                vm.load(user: u, activity: a, goal: g, prefs: p)
            }
        }
    }
}

private struct MealRow: View {
    let recipeId: String
    @State private var recipe: Recipe? = nil
    private let store = RecipeStore()

    var body: some View {
        let r = recipe ?? store.recipe(withId: recipeId)
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(.gray.opacity(0.15))
                    .frame(width: 56, height: 56)
                Image(systemName: "fork.knife.circle")
                    .imageScale(.large)
                    .foregroundStyle(.secondary)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(r?.title ?? recipeId)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                if let n = r?.nutrition {
                    Text("\(n.calories) kcal • P \(Int(n.proteinG))g • C \(Int(n.carbsG))g • F \(Int(n.fatG))g")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(.tertiary)
        }
        .padding(10)
        .background(RoundedRectangle(cornerRadius: 10).fill(.ultraThinMaterial))
    }
} 