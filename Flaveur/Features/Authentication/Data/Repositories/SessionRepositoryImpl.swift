//
//  SessionRepositoryImpl.swift
//  Flaveur
//
//  Created by Harsh Khare on 20/06/26.
//

import Foundation

/// A concrete implementation of `SessionRepository` handling persistence via `UserDefaultManager`.
final class SessionRepositoryImpl: SessionRepository {
    private let defaults: UserDefaultManager

    init(defaults: UserDefaultManager = .shared) {
        self.defaults = defaults
    }

    var isOnboarded: Bool {
        defaults.isOnboard
    }

    var isLoggedIn: Bool {
        defaults.isLogin
    }

    func setOnboarded(_ value: Bool) {
        defaults.isOnboard = value
    }

    func saveUserSession(_ session: AuthSession) {
        defaults.isLogin = true
        defaults.save(session.user, forKey: .userData)
        defaults.save(session.accessToken, forKey: .token)
        defaults.save(session.refreshToken, forKey: .refreshToken)
    }

    func fetchUserSession() -> User? {
        defaults.fetchOptional(forKey: .userData)
    }

    func fetchAccessToken() -> String? {
        defaults.fetchOptional(forKey: .token)
    }

    func clearSession() {
        defaults.isLogin = false
        defaults.remove(forKey: .userData)
        defaults.remove(forKey: .token)
        defaults.remove(forKey: .refreshToken)
    }
}
