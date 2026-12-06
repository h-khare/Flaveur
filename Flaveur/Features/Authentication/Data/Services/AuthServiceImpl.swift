//
//  AuthServiceImpl.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

final class AuthServiceImpl: AuthService {
    private let networkManager: NetworkService

    init(networkManager: NetworkService) {
        self.networkManager = networkManager
    }

    func loginUser(payload: LoginRequestDTO) async throws -> UserDTO {
        try await networkManager.request(
            endpoint: AuthEndpoint.login(payload: payload),
            responseModel: UserDTO.self
        )
    }

    func registerUser(payload: SignupRequestDTO) async throws -> UserDTO {
        try await networkManager.request(
            endpoint: AuthEndpoint.register(payload: payload),
            responseModel: UserDTO.self
        )
    }
}
