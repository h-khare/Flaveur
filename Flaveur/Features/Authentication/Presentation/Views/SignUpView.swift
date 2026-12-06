//
//  SignUpView.swift
//  Flaveur
//
//  Created by mac on 12/04/26.
//

import SwiftUI

struct SignUpView: View {

    // MARK: - Properties
    @StateObject private var viewModel: SignUpViewModel
    @EnvironmentObject private var appCoordinator: AppCoordinator
    @EnvironmentObject private var authCoordinator: AuthCoordinator
    @StateObject private var focusManager = FormFocusManager<SignUpField>()
    @FocusState private var activeField: SignUpField?

    // MARK: - Initializer
    init(viewModel: @autoclosure @escaping () -> SignUpViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel())
    }

    // MARK: - Body
    var body: some View {
        ZStack {
            Color.clear
                .contentShape(Rectangle())
                .onTapGesture { activeField = nil }

            content
        }
        .appBackground()
        .navigationBarBackButtonHidden(true)
        .synchronize($focusManager.activeField, with: $activeField)
    }
}

// MARK: - Subviews
private extension SignUpView {
    var content: some View {
        VStack(spacing: 0) {
            AppText("Sign Up", style: .titleLarge)
                .padding(.vertical, 40)

            ScrollView(showsIndicators: false) {
                signUpForm
                signUpButtonSection
                socialContent
            }
        }
        .padding(.horizontal, 20)
    }

    var signUpForm: some View {
        VStack(spacing: 8) {
            AppTextField(
                text: $viewModel.fullName,
                name: "Full Name",
                placeholder: "Enter name here",
                type: .text,
                errorMessage: viewModel.errors[.fullName],
                fieldIdentity: .fullName,
                focusState: $activeField,
                onNext: { focusManager.advanceFocus(from: .fullName, sheetFieldIdentity: .dateOfBirth) }
            )

            AppTextField(
                text: $viewModel.email,
                name: "Email",
                placeholder: "Enter email here",
                type: .email,
                errorMessage: viewModel.errors[.email],
                fieldIdentity: .email,
                focusState: $activeField,
                onNext: { focusManager.advanceFocus(from: .email, sheetFieldIdentity: .dateOfBirth) },
                onPrevious: { focusManager.reverseFocus(from: .email, sheetFieldIdentity: .dateOfBirth) }
            )

            AppTextField(
                text: $viewModel.phone,
                name: "Phone Number",
                placeholder: "Enter number here",
                type: .phone,
                errorMessage: viewModel.errors[.phone],
                countryCode: $viewModel.countryCode,
                fieldIdentity: .phone,
                focusState: $activeField,
                onNext: { focusManager.advanceFocus(from: .phone, sheetFieldIdentity: .dateOfBirth) },
                onPrevious: { focusManager.reverseFocus(from: .phone, sheetFieldIdentity: .dateOfBirth) }
            )

            AppTextField(
                text: $viewModel.dateOfBirth,
                name: "Date of Birth",
                placeholder: "Select Date of Birth",
                type: .date,
                errorMessage: viewModel.errors[.dateOfBirth],
                fieldIdentity: .dateOfBirth,
                focusState: $activeField,
                isSheetPresented: $focusManager.showSheetField,
                onNext: { focusManager.advanceFocus(from: .dateOfBirth, sheetFieldIdentity: .dateOfBirth) }
            )

            AppTextField(
                text: $viewModel.password,
                name: "Password",
                placeholder: "Enter password here",
                type: .password,
                errorMessage: viewModel.errors[.password],
                fieldIdentity: .password,
                focusState: $activeField,
                onNext: { focusManager.advanceFocus(from: .password, sheetFieldIdentity: .dateOfBirth) },
                onPrevious: { focusManager.reverseFocus(from: .password, sheetFieldIdentity: .dateOfBirth) }
            )

            AppTextField(
                text: $viewModel.confirmPassword,
                name: "Confirm Password",
                placeholder: "Confirm password here",
                type: .password,
                errorMessage: viewModel.errors[.confirmPassword],
                fieldIdentity: .confirmPassword,
                focusState: $activeField,
                onPrevious: { focusManager.reverseFocus(from: .confirmPassword, sheetFieldIdentity: .dateOfBirth) },
                isLastField: true
            )
        }
    }

    var signUpButtonSection: some View {
        VStack(spacing: 10) {
            AppText("By continuing, you agree to \nTerms of Use and Privacy Policy.", style: .cookingTime, alignment: .center)
            AppButton(
                title: "Sign Up",
                isValid: viewModel.isFormValid,
                isLoading: Binding(
                    get: { viewModel.isLoading },
                    set: { _ in }
                ),
                style: .recipeTitle
            ) {
                activeField = nil
                Task {
                    let success = await viewModel.registerUser()
                    guard success else { return }
                    appCoordinator.updateFlow(to: .main)
                }
            }
        }
    }

    var socialContent: some View {
        VStack(spacing: 16) {
            AppText("or Sign up with", style: .instructionStep)

            HStack(spacing: 24) {
                SocialIcon(image: .google) {}
                SocialIcon(image: .facebook) {}
            }

            Button(action: { authCoordinator.pop() }) {
                AppText("Already have an account? Login", style: .instructionStep)
            }
        }
        .padding(.vertical, 20)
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
    SignUpView(viewModel: container.makeSignUpViewModel())
        .environmentObject(AppCoordinator(sessionRepository: sessionRepository))
        .environmentObject(container.authCoordinator)
        .environmentObject(ThemeManager.create())
}
