//
//  AppDIContainer.swift
//  Flaveur
//
//  Created by mac on 04/04/26.
//

import Foundation

// MARK: - AppDIContainer
@MainActor
final class AppDIContainer: ObservableObject {

    // MARK: - Core Dependencies
    let networkService: NetworkService
    let sessionRepository: SessionRepository

    // MARK: - Initializer
    init(
        networkService: NetworkService = NetworkAssembly.assemble(environment: .production),
        sessionRepository: SessionRepository = SessionRepositoryImpl()
    ) {
        self.networkService = networkService
        self.sessionRepository = sessionRepository
    }

    // MARK: - Root Coordinator
    lazy var appCoordinator: AppCoordinator = {
        AppCoordinator(sessionRepository: sessionRepository)
    }()

    // MARK: - Feature Containers
    lazy var onboardingDIContainer: OnboardingDIContainer = {
        OnboardingDIContainer(sessionRepository: sessionRepository)
    }()

    lazy var authDIContainer: AuthDIContainer = {
        AuthDIContainer(networkService: networkService, sessionRepository: sessionRepository)
    }()

    lazy var mainDIContainer: MainDIContainer = {
        MainDIContainer(networkService: networkService, sessionRepository: sessionRepository)
    }()
}
