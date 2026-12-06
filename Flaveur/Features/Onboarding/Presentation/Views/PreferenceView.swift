//
//  PreferenceView.swift
//  Flaveur
//
//  Created by mac on 05/04/26.
//

import SwiftUI

// MARK: - PreferenceView
struct PreferenceView: View {

    // MARK: - Properties
    @EnvironmentObject private var theme: ThemeManager
    @EnvironmentObject private var appCoordinator: AppCoordinator
    @EnvironmentObject private var onboardingCoordinator: OnboardingCoordinator
    @StateObject private var viewModel: PreferenceViewModel
    @Namespace private var animation

    // MARK: - Initializer
    init(viewModel: @autoclosure @escaping () -> PreferenceViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel())
    }

    // MARK: - Body
    var body: some View {
        contentView()
    }
}

// MARK: - Subviews
private extension PreferenceView {

    @ViewBuilder
    func contentView() -> some View {
        VStack(alignment: .center, spacing: 0) {
            header()
            preferenceSteps()
            mainContent()
            footer()
        }
    }

    func mainContent() -> some View {
        TabView(selection: $viewModel.preferenceStep) {
            CookingLevelView(viewModel: viewModel)
                .tag(PreferenceSteps.cookingLevel)

            CuisinesPreferenceView(viewModel: viewModel)
                .tag(PreferenceSteps.preferences)

            AllergicView(viewModel: viewModel)
                .tag(PreferenceSteps.allergic)
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .animation(.easeInOut, value: viewModel.preferenceStep)
    }

    func preferenceSteps() -> some View {
        HStack(spacing: 0) {
            ForEach(PreferenceSteps.allCases, id: \.rawValue) { step in
                RoundedRectangle(cornerRadius: 12)
                    .fill(viewModel.preferenceStep == step ? Color.primaryDark : .clear)
                    .frame(width: 65, height: 12)
                    .matchedGeometryEffect(id: step, in: animation)
            }
        }
        .background(theme.currentTheme.colors.seprator)
        .cornerRadius(12, corners: .allCorners)
        .padding(.top, 5)
        .padding(.bottom, 42)
    }

    func header() -> some View {
        HStack {
            Button {
                withAnimation {
                    switch viewModel.preferenceStep {
                    case .cookingLevel:
                        onboardingCoordinator.pop()
                    case .preferences:
                        viewModel.preferenceStep = .cookingLevel
                    case .allergic:
                        viewModel.preferenceStep = .preferences
                    }
                }
            } label: {
                Image(appImage: .back)
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            Spacer()
        }
    }

    func footer() -> some View {
        HStack {
            if viewModel.preferenceStep == .preferences {
                button("Skip", color: theme.currentTheme.colors.primary, background: theme.currentTheme.colors.primaryLight) {
                    withAnimation {
                        viewModel.preferenceStep = .allergic
                    }
                }
            }

            button("Continue", color: theme.currentTheme.colors.background, background: theme.currentTheme.colors.primary) {
                withAnimation {
                    switch viewModel.preferenceStep {
                    case .cookingLevel:
                        viewModel.preferenceStep = .preferences
                    case .preferences:
                        viewModel.preferenceStep = .allergic
                    case .allergic:
                        viewModel.completeOnboarding()
                        appCoordinator.updateFlow(to: .auth)
                    }
                }
            }
        }
        .padding(.top, 20)
        .padding(.horizontal, 36)
    }

    func button(_ text: String, color: Color, background: Color, callback: @escaping () -> Void) -> some View {
        Button(action: callback) {
            AppText(text, style: .recipeTitle, color: color)
                .padding(.vertical, 11)
                .frame(maxWidth: 200)
                .background(background)
                .clipShape(RoundedRectangle(cornerRadius: 30))
        }
    }
}

// MARK: - Preview
#Preview {
    let sessionRepository = SessionRepositoryImpl()
    let container = OnboardingDIContainer(sessionRepository: sessionRepository)
    PreferenceView(viewModel: container.makePreferenceViewModel())
        .environmentObject(ThemeManager.create())
        .environmentObject(AppCoordinator(sessionRepository: sessionRepository))
        .environmentObject(container.onboardingCoordinator)
}
