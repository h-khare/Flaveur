//
//  AuthDIContainer.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

@MainActor
final class AuthDIContainer: ObservableObject {

    // MARK: - Dependencies
    private let networkService: NetworkService
    private let sessionRepository: SessionRepository

    // MARK: - Initializer
    init(networkService: NetworkService, sessionRepository: SessionRepository) {
        self.networkService = networkService
        self.sessionRepository = sessionRepository
    }

    // MARK: - Coordinators & ViewModels
    lazy var authCoordinator: AuthCoordinator = {
        AuthCoordinator(authDIContainer: self)
    }()

    func makeLoginViewModel() -> LoginViewModel {
        LoginViewModel(useCase: authUseCase)
    }

    func makeSignUpViewModel() -> SignUpViewModel {
        SignUpViewModel(useCase: authUseCase)
    }

    // MARK: - Services
    private lazy var authService: AuthService = {
        AuthServiceImpl(networkManager: networkService)
    }()

    // MARK: - Repositories
    private lazy var authRepository: AuthRepository = {
        AuthRepositoryImpl(authService: authService)
    }()

    // MARK: - Use Cases
    private lazy var authUseCase: AuthUseCase = {
        AuthUseCase(authRepository: authRepository, sessionRepository: sessionRepository)
    }()
}
