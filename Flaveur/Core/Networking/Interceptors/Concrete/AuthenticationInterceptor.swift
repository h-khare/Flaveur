//
//  AuthenticationInterceptor.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

public final class AuthenticationInterceptor: RequestInterceptor {
    private let tokenProvider: @Sendable () -> String?

    public init(tokenProvider: @escaping @Sendable () -> String? = {
        UserDefaultManager.shared.fetchOptional(forKey: .token)
    }) {
        self.tokenProvider = tokenProvider
    }

    public func intercept(_ request: URLRequest) async throws -> URLRequest {
        var modifiedRequest = request
        if let token = tokenProvider(), !token.isEmpty {
            modifiedRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        return modifiedRequest
    }
}
