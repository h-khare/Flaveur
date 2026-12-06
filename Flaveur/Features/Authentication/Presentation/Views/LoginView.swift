//
//  LoginView.swift
//  Flaveur
//
//  Created by mac on 11/04/26.
//

import SwiftUI

struct LoginView: View {

    // MARK: - Properties
    @EnvironmentObject private var appCoordinator: AppCoordinator
    @EnvironmentObject private var authCoordinator: AuthCoordinator
    @FocusState private var activeField: LoginField?
    @StateObject private var viewModel: LoginViewModel

    // MARK: - Initializer
    init(viewModel: @autoclosure @escaping () -> LoginViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel())
    }

    // MARK: - Body
    var body: some View {
        ZStack {
            content
        }
        .appBackground()
        .onTapGesture {
            activeField = nil
        }
    }
}

// MARK: - Subviews
private extension LoginView {

    var content: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 0) {
                AppText("Login", style: .titleLarge)
                    .padding(.top, 40)

                loginForm
                    .padding(.top, 60)

                loginButtonSection
                    .padding(.top, 40)

                socialContent
                    .padding(.top, 60)
                    .padding(.bottom, 20)
            }
            .padding(.horizontal, 20)
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("")
    }

    var loginForm: some View {
        VStack(spacing: 8) {
            AppTextField(
                text: $viewModel.email,
                name: "Email",
                placeholder: "Enter email here",
                type: .email,
                errorMessage: viewModel.errors[.email],
                fieldIdentity: .email,
                focusState: $activeField,
                onNext: { activeField = .password }
            )

            AppTextField(
                text: $viewModel.password,
                name: "Password",
                placeholder: "Enter password here",
                type: .password,
                errorMessage: viewModel.errors[.password],
                fieldIdentity: .password,
                focusState: $activeField,
                onPrevious: { activeField = .email },
                isLastField: true
            )
        }
    }

    var loginButtonSection: some View {
        VStack(spacing: 12) {
            AppButton(
                title: "Login",
                isValid: viewModel.isFormValid,
                isLoading: Binding(
                    get: { viewModel.isLoading },
                    set: { _ in }
                ),
                style: .recipeTitle
            ) {
                activeField = nil
                Task {
                    let success = await viewModel.login()
                    guard success else { return }
                    appCoordinator.updateFlow(to: .main)
                }
            }

            Button(action: {}) {
                AppText("Forgot Password?", style: .titleXtraSmall)
            }
        }
    }

    var socialContent: some View {
        VStack(spacing: 16) {
            AppText("or sign in with", style: .instructionStep)

            HStack(spacing: 24) {
                SocialIcon(image: .google) {}
                SocialIcon(image: .facebook) {}
            }

            Button(action: { authCoordinator.push(.register) }) {
                AppText("Don’t have an account? Sign Up", style: .instructionStep)
            }
        }
    }
}

// MARK: - Reusable Components
private struct SocialIcon: View {
    let image: AppImage
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(appImage: image)
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
        }
    }
}

// MARK: - Preview
#Preview {
    let sessionRepository = SessionRepositoryImpl()
    let container = AuthDIContainer(
        networkService: NetworkAssembly.assemble(environment: .production),
        sessionRepository: sessionRepository
    )
    LoginView(viewModel: container.makeLoginViewModel())
        .environmentObject(AppCoordinator(sessionRepository: sessionRepository))
        .environmentObject(container.authCoordinator)
        .environmentObject(ThemeManager.create())
}
