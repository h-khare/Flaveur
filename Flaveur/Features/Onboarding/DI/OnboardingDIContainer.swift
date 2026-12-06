//
//  OnboardingDIContainer.swift
//  Flaveur
//
//  Created by mac on 05/04/26.
//

import Foundation

@MainActor
final class OnboardingDIContainer: ObservableObject {

    // MARK: - Dependencies
    private let sessionRepository: SessionRepository

    // MARK: - Initializer
    init(sessionRepository: SessionRepository) {
        self.sessionRepository = sessionRepository
    }

    // MARK: - Coordinators & ViewModels
    lazy var onboardingCoordinator: OnboardingCoordinator = {
        OnboardingCoordinator(onboardingDIContainer: self)
    }()

    func makeOnboardingViewModel() -> OnboardingViewModel {
        OnboardingViewModel()
    }

    func makePreferenceViewModel() -> PreferenceViewModel {
        PreferenceViewModel(sessionRepository: sessionRepository)
    }
}
