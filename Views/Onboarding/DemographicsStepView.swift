import SwiftUI

struct DemographicsStepView: View {
    @ObservedObject var vm: OnboardingViewModel
    var body: some View {
        Form {
            Section("Age & Sex") {
                Stepper("Age: \(vm.user.ageYears)", value: $vm.user.ageYears, in: 10...100)
                Picker("Sex", selection: $vm.user.sex) {
                    Text("Male").tag(Sex.male)
                    Text("Female").tag(Sex.female)
                    Text("Other").tag(Sex.other)
                }
            }
            Section("Body Metrics") {
                Stepper("Height: \(vm.user.heightCm) cm", value: $vm.user.heightCm, in: 120...220)
                Stepper("Weight: \(Int(vm.user.weightKg)) kg", value: $vm.user.weightKg, in: 30...200, step: 1)
            }
        }
        .navigationTitle("Demographics")
    }
} 