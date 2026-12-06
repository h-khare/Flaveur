//
//  UserDTO.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

// MARK: - UserDTO
public struct UserDTO: Decodable {
    let success: Bool?
    let message: String?
    let data: UserDTOData?
    let statusCode: Int?
    let timestamp: String?

    func toDomain() -> AuthSession? {
        guard
            let user = data?.user,
            let accessToken = data?.accessToken,
            let refreshToken = data?.refreshToken
        else {
            return nil
        }

        return AuthSession(
            user: user,
            accessToken: accessToken,
            refreshToken: refreshToken
        )
    }
}

// MARK: - UserDTOData
public struct UserDTOData: Decodable {
    let user: User?
    let accessToken: String?
    let refreshToken: String?
}
