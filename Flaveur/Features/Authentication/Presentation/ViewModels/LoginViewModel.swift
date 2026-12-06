//
//  LoginViewModel.swift
//  Flaveur
//
//  Created by Harsh Khare on 11/04/26.
//

import Foundation

enum LoginField: Hashable, CaseIterable {
    case email
    case password
}

// MARK: - LoginViewModel
@MainActor
final class LoginViewModel: BaseViewModel<EmptyResponse> {

    // MARK: - Properties
    @Published var isFormValid: Bool = false
    @Published var email: String = "" {
        didSet { validateForm() }
    }
    @Published var password: String = "" {
        didSet { validateForm() }
    }
    @Published var errors: [LoginField: String] = [:]

    private let useCase: AuthUseCase

    private let validationRegistry: [LoginField: FieldValidator] = [
        .email: FieldValidator(rules: [RequiredRule(), EmailValidationRule()]),
        .password: FieldValidator(rules: [RequiredRule(), PasswordCriteriaRule()])
    ]

    // MARK: - Initializer
    init(useCase: AuthUseCase) {
        self.useCase = useCase
        super.init()
        validateForm()
    }

    // MARK: - Validation
    private func validateForm() {
        var incomingErrors: [LoginField: String] = [:]
        let inputMap: [LoginField: String] = [
            .email: email,
            .password: password
        ]

        for (field, value) in inputMap {
            if let error = validationRegistry[field]?.validate(value) {
                incomingErrors[field] = error
            }
        }

        errors = incomingErrors
        isFormValid = incomingErrors.isEmpty
    }

    // MARK: - Actions
    func login() async -> Bool {
        await executeTask {
            try await useCase.login(
                credentials: LoginCredentials(email: email, password: password)
            )
        }
    }
}
