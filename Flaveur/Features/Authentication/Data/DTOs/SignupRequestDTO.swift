//
//  SignupRequestDTO.swift
//  Flaveur
//
//  Created by mac on 31/05/26.
//

import Foundation

public struct SignupRequestDTO: Encodable {
    let name: String
    let email: String
    let phone: String
    let countryCode: String
    let password: String

    init(data: SignupData) {
        self.name = data.name
        self.email = data.email
        self.phone = data.phone
        self.countryCode = data.countryCode
        self.password = data.password
    }
}
