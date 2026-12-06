//
//  AuthEndpoint.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

public enum AuthEndpoint: Endpoint {
    case login(payload: LoginRequestDTO)
    case register(payload: SignupRequestDTO)

    public var path: String {
        switch self {
        case .login:
            return "/auth/login"
        case .register:
            return "/auth/register"
        }
    }

    public var method: HttpMethod {
        switch self {
        case .login, .register:
            return .POST
        }
    }

    public var body: Encodable? {
        switch self {
        case .login(let payload):
            return payload
        case .register(let payload):
            return payload
        }
    }
}
