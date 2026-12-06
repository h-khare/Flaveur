//
//  AppCoordinator.swift
//  Flaveur
//
//  Created by mac on 04/04/26.
//

import SwiftUI

// MARK: - AppFlow
enum AppFlow: String, CaseIterable {
    case splash = "Splash"
    case onboarding = "Onboarding"
    case auth = "Auth"
    case main = "Main"
}

// MARK: - AppCoordinator
@MainActor
final class AppCoordinator: ObservableObject {

    // MARK: - Properties
    @Published var appFlow: AppFlow = .splash
    private let sessionRepository: SessionRepository

    // MARK: - Initializer
    init(sessionRepository: SessionRepository) {
        self.sessionRepository = sessionRepository
        resolveInitialFlow()
    }

    // MARK: - Flow Transitions
    func updateFlow(to newState: AppFlow) {
        withAnimation(.easeInOut(duration: 0.4)) {
            appFlow = newState
        }
    }

    func resolveInitialFlow() {
        if sessionRepository.isLoggedIn {
            updateFlow(to: .main)
        } else if sessionRepository.isOnboarded {
            updateFlow(to: .auth)
        }
    }
}
