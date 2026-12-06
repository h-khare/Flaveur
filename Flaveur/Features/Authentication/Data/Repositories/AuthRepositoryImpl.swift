//
//  AuthRepositoryImpl.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

final class AuthRepositoryImpl: AuthRepository {
    private let authService: AuthService

    init(authService: AuthService) {
        self.authService = authService
    }

    func login(credentials: LoginCredentials) async throws -> AuthSession {
        let dto = try await authService.loginUser(payload: LoginRequestDTO(credentials: credentials))
        guard let session = dto.toDomain() else {
            throw NetworkError.invalidResponse
        }
        return session
    }

    func registerUser(data: SignupData) async throws -> AuthSession {
        let dto = try await authService.registerUser(payload: SignupRequestDTO(data: data))
        guard let session = dto.toDomain() else {
            throw NetworkError.invalidResponse
        }
        return session
    }
}
