import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Title and nutrition summary
                VStack(alignment: .leading, spacing: 8) {
                    Text(recipe.title)
                        .font(.title2)
                        .fontWeight(.semibold)
                    HStack(spacing: 12) {
                        Label("\(recipe.nutrition.calories) kcal", systemImage: "flame")
                        Label("P \(Int(recipe.nutrition.proteinG))g", systemImage: "bolt")
                        Label("C \(Int(recipe.nutrition.carbsG))g", systemImage: "leaf")
                        Label("F \(Int(recipe.nutrition.fatG))g", systemImage: "drop")
                    }
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                }

                // Ingredients
                VStack(alignment: .leading, spacing: 8) {
                    Text("Ingredients")
                        .font(.headline)
                    ForEach(Array(recipe.ingredients.enumerated()), id: \.offset) { _, ing in
                        HStack {
                            Circle().fill(.secondary).frame(width: 6, height: 6)
                            Text("\(ing.quantity, specifier: "%.0f") \(ing.unit) \(ing.name)")
                        }
                    }
                }

                // Steps
                VStack(alignment: .leading, spacing: 8) {
                    Text("Steps")
                        .font(.headline)
                    ForEach(Array(recipe.steps.enumerated()), id: \.offset) { idx, step in
                        HStack(alignment: .top, spacing: 8) {
                            Text("\(idx + 1).")
                                .fontWeight(.semibold)
                            Text(step)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Recipe")
        .navigationBarTitleDisplayMode(.inline)
    }
} 