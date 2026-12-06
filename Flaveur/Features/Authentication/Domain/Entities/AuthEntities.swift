//
//  AuthEntities.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

// MARK: - Domain Credentials
public struct LoginCredentials: Equatable, Sendable {
    public let email: String
    public let password: String

    public init(email: String, password: String) {
        self.email = email
        self.password = password
    }
}

public struct SignupData: Equatable, Sendable {
    public let name: String
    public let email: String
    public let phone: String
    public let countryCode: String
    public let password: String

    public init(name: String, email: String, phone: String, countryCode: String, password: String) {
        self.name = name
        self.email = email
        self.phone = phone
        self.countryCode = countryCode
        self.password = password
    }
}

// MARK: - Domain User & Session
public struct User: Codable, Equatable, Sendable {
    public let userID: String?
    public let name: String?
    public let email: String?
    public let bio: String?
    public let phone: String?
    public let role: String?
    public let countryCode: String?
    public let profilePicture: String?
    public let cookingLevel: String?
    public let preferences: [String]?
    public let allergies: [String]?
    public let createdAt: String?

    enum CodingKeys: String, CodingKey {
        case userID = "userId"
        case name, email, role, bio, phone, countryCode, profilePicture, cookingLevel, preferences, allergies, createdAt
    }
}

public struct AuthSession: Equatable, Sendable {
    public let user: User
    public let accessToken: String
    public let refreshToken: String

    public init(user: User, accessToken: String, refreshToken: String) {
        self.user = user
        self.accessToken = accessToken
        self.refreshToken = refreshToken
    }
}
