//
//  SessionRepository.swift
//  Flaveur
//
//  Created by Harsh Khare on 20/06/26.
//

import Foundation

/// Defines the abstraction contract for persisting and retrieving user authentication and onboarding session state.
protocol SessionRepository {
    var isOnboarded: Bool { get }
    var isLoggedIn: Bool { get }

    func setOnboarded(_ value: Bool)
    func saveUserSession(_ session: AuthSession)
    func fetchUserSession() -> User?
    func fetchAccessToken() -> String?
    func clearSession()
}
