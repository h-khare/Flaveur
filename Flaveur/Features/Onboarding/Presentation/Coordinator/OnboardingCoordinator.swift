//
//  OnboardingCoordinator.swift
//  Flaveur
//
//  Created by mac on 05/04/26.
//

import SwiftUI

/// Supported routes within the Onboarding user experience flow.
enum OnboardingRoute: Hashable {
    case onboardFirst
    case onboardSecond
    case onboardThird
    case preference
}

/// Manages navigation state hierarchies and routing flows for the Onboarding module.
@MainActor
final class OnboardingCoordinator: Coordinator {

    // MARK: - Properties
    let onboardingDIContainer: OnboardingDIContainer
    @Published var routes = NavigationPath()
    @Published var onboardSteps: OnboardingSteps = .firstScreen

    // MARK: - Initialization
    init(onboardingDIContainer: OnboardingDIContainer) {
        self.onboardingDIContainer = onboardingDIContainer
    }

    // MARK: - Route Builder
    @ViewBuilder
    func build(_ route: OnboardingRoute) -> some View {
        switch route {
        case .onboardFirst:
            OnboardingFirst(viewModel: self.onboardingDIContainer.makeOnboardingViewModel())
        case .onboardSecond:
            OnboardingFirst(viewModel: self.onboardingDIContainer.makeOnboardingViewModel())
        case .onboardThird:
            OnBoardingThirdView()
        case .preference:
            PreferenceView(viewModel: self.onboardingDIContainer.makePreferenceViewModel())
        }
    }
}
