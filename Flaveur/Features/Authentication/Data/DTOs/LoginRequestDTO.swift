//
//  LoginRequestDTO.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import Foundation

public struct LoginRequestDTO: Encodable {
    let email: String
    let password: String

    init(credentials: LoginCredentials) {
        self.email = credentials.email
        self.password = credentials.password
    }
}
