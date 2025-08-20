import SwiftUI

struct GoalStepView: View {
    @ObservedObject var vm: OnboardingViewModel
    var body: some View {
        Form {
            Picker("Goal", selection: $vm.goal.type) {
                Text("Gain").tag(GoalType.gain)
                Text("Maintain").tag(GoalType.maintain)
                Text("Lose").tag(GoalType.lose)
            }
            .pickerStyle(.segmented)

            if vm.goal.type != .maintain {
                Section("Rate") {
                    Slider(value: Binding(get: {
                        vm.goal.ratePerWeekKg ?? (vm.goal.type == .gain ? 0.25 : 0.25)
                    }, set: { newVal in
                        vm.goal.ratePerWeekKg = newVal
                    }), in: 0.1...0.7, step: 0.05) {
                        Text("Rate")
                    } minimumValueLabel: {
                        Text("0.1")
                    } maximumValueLabel: {
                        Text("0.7 kg/wk")
                    }
                    Text("~\(String(format: "%.2f", vm.goal.ratePerWeekKg ?? 0.25)) kg/week")
                        .foregroundStyle(.secondary)
                        .font(.caption)
                }
            }
        }
        .navigationTitle("Goal")
    }
} 