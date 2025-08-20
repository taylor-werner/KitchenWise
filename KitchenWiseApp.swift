//
//  KitchenWiseApp.swift
//  KitchenWise
//
//  Created by Taylor Werner on 6/8/2025.
//

import SwiftUI

@main
struct KitchenWiseApp: App {
    @StateObject private var appState = AppState()
    var body: some Scene {
        WindowGroup {
            Group {
                if appState.hasCompletedOnboarding {
                    DashboardView()
                } else {
                    OnboardingFlowView()
                }
            }
            .environmentObject(appState)
        }
    }
}
