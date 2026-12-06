//
//  NetworkAssembly.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

/// A dedicated assembly factory that encapsulates the construction logic for the application's network infrastructure.
public struct NetworkAssembly {

    /// Compiles and builds the network engine pipeline configuration for the given environment.
    public static func assemble(
        environment: AppEnvironment,
        tokenProvider: @escaping @Sendable () -> String? = {
            UserDefaultManager.shared.fetchOptional(forKey: .token)
        }
    ) -> NetworkService {
        let requestBuilder = RequestBuilder(baseURL: environment.baseURL)
        let apiClient = URLSessionAPIClient()
        let loggerInterceptor = LoggingInterceptor(environment: environment)
        let authInterceptor = AuthenticationInterceptor(tokenProvider: tokenProvider)

        return NetworkManager(
            requestBuilder: requestBuilder,
            apiClient: apiClient,
            requestInterceptors: [authInterceptor, loggerInterceptor],
            responseInterceptors: [loggerInterceptor]
        )
    }
}
