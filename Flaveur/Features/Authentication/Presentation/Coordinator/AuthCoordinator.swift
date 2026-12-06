//
//  AuthCoordinator.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import SwiftUI

// MARK: - AuthRoute
enum AuthRoute: String, CaseIterable, Hashable {
    case login
    case register
}

// MARK: - AuthCoordinator
@MainActor
final class AuthCoordinator: Coordinator {
    let authDIContainer: AuthDIContainer
    @Published var routes = NavigationPath()

    init(authDIContainer: AuthDIContainer) {
        self.authDIContainer = authDIContainer
    }

    @ViewBuilder
    func build(_ route: AuthRoute) -> some View {
        switch route {
        case .login:
            LoginView(viewModel: self.authDIContainer.makeLoginViewModel())
        case .register:
            SignUpView(viewModel: self.authDIContainer.makeSignUpViewModel())
        }
    }
}
