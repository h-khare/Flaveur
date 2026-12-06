//
//  OnboardingViewModel.swift
//  Flaveur
//
//  Created by mac on 05/04/26.
//

import Foundation

enum OnboardingSteps: String, CaseIterable {
    case firstScreen
    case secondScreen
}

// MARK: - OnboardingViewModel
@MainActor
final class OnboardingViewModel: ObservableObject {
    @Published var currentStep: OnboardingSteps = .firstScreen
}
