//
//  AuthRepository.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

protocol AuthRepository {
    func login(credentials: LoginCredentials) async throws -> AuthSession
    func registerUser(data: SignupData) async throws -> AuthSession
}
