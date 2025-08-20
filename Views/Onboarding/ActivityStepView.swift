import SwiftUI

struct ActivityStepView: View {
    @ObservedObject var vm: OnboardingViewModel
    var body: some View {
        Form {
            Section("Sport") {
                Picker("Type", selection: $vm.activity.sport) {
                    Text("Soccer").tag(SportType.soccer)
                    Text("Running").tag(SportType.running)
                    Text("Gym").tag(SportType.gym)
                    Text("Other").tag(SportType.other)
                }
                Picker("Intensity", selection: $vm.activity.intensity) {
                    Text("Low").tag(Intensity.low)
                    Text("Moderate").tag(Intensity.moderate)
                    Text("High").tag(Intensity.high)
                }
            }
            Section("Schedule") {
                Stepper("Sessions/week: \(vm.activity.sessionsPerWeek)", value: $vm.activity.sessionsPerWeek, in: 0...14)
                Stepper("Avg session: \(vm.activity.averageSessionMinutes) min", value: $vm.activity.averageSessionMinutes, in: 0...240, step: 10)
            }
        }
        .navigationTitle("Activity")
    }
} 