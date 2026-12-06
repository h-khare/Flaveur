//
//  OnboardingFirst.swift
//  Flaveur
//
//  Created by mac on 09/03/26.
//

import SwiftUI

// MARK: - OnboardingFirst
struct OnboardingFirst: View {

    // MARK: - Properties
    @EnvironmentObject private var theme: ThemeManager
    @EnvironmentObject private var onboardingCoordinator: OnboardingCoordinator
    @StateObject private var viewModel: OnboardingViewModel

    // MARK: - Initializer
    init(viewModel: @autoclosure @escaping () -> OnboardingViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel())
    }

    // MARK: - Body
    var body: some View {
        contentView()
            .appBackground()
    }
}

// MARK: - Subviews
private extension OnboardingFirst {

    @ViewBuilder
    func contentView() -> some View {
        VStack(alignment: .leading, spacing: 0) {
            header()
            heading()
            onBoardContent()
        }
        .ignoresSafeArea(.container, edges: .all)
    }

    func heading() -> some View {
        VStack(alignment: .leading, spacing: 10) {
            AppText("Get inspired", style: .recipeTitle)
                .frame(maxWidth: .infinity, alignment: .leading)
            AppText("Get inspired with our daily recipe recommendations.", style: .labelRegular)
        }
        .padding(20)
    }

    func header() -> some View {
        Button {
            withAnimation {
                onboardingCoordinator.onboardSteps = .firstScreen
            }
        } label: {
            Image(appImage: .back)
        }
        .padding(.horizontal, 20)
        .padding(.top, 60)
    }

    func onBoardContent() -> some View {
        ZStack(alignment: .bottom) {
            Group {
                if onboardingCoordinator.onboardSteps == .firstScreen {
                    Image(appImage: .onboarding1)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } else {
                    Image(appImage: .onboarding2)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                }
            }

            VStack {
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [.white, .white.opacity(0)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(height: 300)
                Spacer()
            }

            footer()
        }
        .ignoresSafeArea()
    }

    func footer() -> some View {
        ZStack(alignment: .bottom) {
            LinearGradient(
                colors: [.white.opacity(0.0), .white],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 150)

            button("Continue") {
                withAnimation(.linear(duration: 0.3)) {
                    if onboardingCoordinator.onboardSteps == .firstScreen {
                        onboardingCoordinator.onboardSteps = .secondScreen
                    } else {
                        onboardingCoordinator.push(.onboardThird)
                    }
                }
            }
            .padding(.bottom, 20)
        }
    }

    func button(_ text: String, callback: @escaping () -> Void) -> some View {
        Button(action: callback) {
            AppText(text, style: .recipeTitle, color: theme.currentTheme.colors.vegan)
                .padding(.vertical, 12)
                .padding(.horizontal, 57)
                .background(.primaryLight)
                .clipShape(RoundedRectangle(cornerRadius: 30))
        }
    }
}

// MARK: - Preview
#Preview {
    let container = OnboardingDIContainer(sessionRepository: SessionRepositoryImpl())
    OnboardingFirst(viewModel: container.makeOnboardingViewModel())
        .environmentObject(ThemeManager.create())
        .environmentObject(container.onboardingCoordinator)
}
