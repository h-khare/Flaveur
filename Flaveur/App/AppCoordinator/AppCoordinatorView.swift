//
//  AppCoordinatorView.swift
//  Flaveur
//
//  Created by mac on 04/04/26.
//

import SwiftUI

// MARK: - AppCoordinatorView
struct AppCoordinatorView: View {

    // MARK: - Properties
    @EnvironmentObject private var container: AppDIContainer
    @EnvironmentObject private var appCoordinator: AppCoordinator

    // MARK: - Body
    var body: some View {
        ZStack {
            switch appCoordinator.appFlow {
            case .splash:
                SplashView()
                    .transition(.opacity)

            case .onboarding:
                OnboardingCoordinatorView()
                    .environmentObject(container.onboardingDIContainer.onboardingCoordinator)
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))

            case .auth:
                AuthCoordinatorView()
                    .environmentObject(container.authDIContainer)
                    .environmentObject(container.authDIContainer.authCoordinator)
                    .transition(.opacity.combined(with: .scale(scale: 0.95, anchor: .center)))

            case .main:
                MainView()
                    .environmentObject(container.mainDIContainer)
                    .environmentObject(container.mainDIContainer.mainCoordinator)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .environmentObject(appCoordinator)
    }
}
