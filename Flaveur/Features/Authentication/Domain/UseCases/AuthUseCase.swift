//
//  AuthUseCase.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

final class AuthUseCase {
    private let authRepository: AuthRepository
    private let sessionRepository: SessionRepository

    init(authRepository: AuthRepository, sessionRepository: SessionRepository) {
        self.authRepository = authRepository
        self.sessionRepository = sessionRepository
    }

    /// Authenticates the user using email and password and persists the resulting session.
    func login(credentials: LoginCredentials) async throws -> AuthSession {
        let session = try await authRepository.login(credentials: credentials)
        sessionRepository.saveUserSession(session)
        return session
    }

    /// Registers a new user account and persists the resulting session.
    func registerUser(data: SignupData) async throws -> AuthSession {
        let session = try await authRepository.registerUser(data: data)
        sessionRepository.saveUserSession(session)
        return session
    }
}
