//
//  SignUpViewModel.swift
//  Flaveur
//
//  Created by mac on 12/04/26.
//

import Foundation

public enum SignUpField: Hashable, CaseIterable {
    case fullName
    case email
    case phone
    case dateOfBirth
    case password
    case confirmPassword
}

// MARK: - SignUpViewModel
@MainActor
final class SignUpViewModel: BaseViewModel<EmptyResponse> {

    // MARK: - Properties
    @Published var fullName: String = "" {
        didSet { validateForm() }
    }
    @Published var email: String = "" {
        didSet { validateForm() }
    }
    @Published var phone: String = "" {
        didSet { validateForm() }
    }
    @Published var countryCode: String = ""
    @Published var dateOfBirth: String = ""
    @Published var password: String = "" {
        didSet { validateForm() }
    }
    @Published var confirmPassword: String = "" {
        didSet { validateForm() }
    }

    @Published var errors: [SignUpField: String] = [:]
    @Published var isFormValid: Bool = false

    private let useCase: AuthUseCase

    private let validationRegistry: [SignUpField: FieldValidator] = [
        .fullName: FieldValidator(rules: [RequiredRule(), MinLengthRule(3), MaxLengthRule(50)]),
        .email: FieldValidator(rules: [RequiredRule(), EmailValidationRule()]),
        .phone: FieldValidator(rules: [RequiredRule(), MinLengthRule(5), MaxLengthRule(15)]),
        .password: FieldValidator(rules: [RequiredRule(), PasswordCriteriaRule()]),
        .confirmPassword: FieldValidator(rules: [RequiredRule()])
    ]

    // MARK: - Initializer
    init(useCase: AuthUseCase) {
        self.useCase = useCase
        super.init()
        validateForm()
    }

    // MARK: - Validation
    private func validateForm() {
        var incomingErrors: [SignUpField: String] = [:]
        let inputMap: [SignUpField: String] = [
            .fullName: fullName,
            .email: email,
            .phone: phone,
            .password: password,
            .confirmPassword: confirmPassword
        ]

        for (field, value) in inputMap {
            if let error = validationRegistry[field]?.validate(value) {
                incomingErrors[field] = error
            }
        }

        if !confirmPassword.isEmpty && password != confirmPassword {
            incomingErrors[.confirmPassword] = "Passwords do not match."
        }

        errors = incomingErrors

        let allFieldsFilled = !fullName.isEmpty
            && !email.isEmpty
            && !phone.isEmpty
            && !password.isEmpty
            && !confirmPassword.isEmpty
        isFormValid = incomingErrors.isEmpty && allFieldsFilled
    }

    // MARK: - Actions
    func registerUser() async -> Bool {
        await executeTask {
            try await useCase.registerUser(
                data: SignupData(
                    name: fullName,
                    email: email,
                    phone: phone,
                    countryCode: countryCode,
                    password: password
                )
            )
        }
    }
}
