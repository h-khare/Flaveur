//
//  CookingLevelView.swift
//  Flaveur
//
//  Created by mac on 05/04/26.
//

import SwiftUI

// MARK: - CookingLevelView
struct CookingLevelView: View {

    // MARK: - Properties
    @EnvironmentObject private var theme: ThemeManager
    @ObservedObject var viewModel: PreferenceViewModel
    @Namespace private var animation

    // MARK: - Body
    var body: some View {
        contentView()
    }
}

// MARK: - Subviews
private extension CookingLevelView {

    @ViewBuilder
    func contentView() -> some View {
        VStack(spacing: 20) {
            heading()
            mainContent()
        }
        .padding(.horizontal, 36)
    }

    func mainContent() -> some View {
        ScrollView(showsIndicators: false) {
            LazyVStack {
                ForEach($viewModel.cookingLevels, id: \.id) { level in
                    levelRow(level)
                }
            }
        }
    }

    func levelRow(_ level: Binding<CookingLevelModel>) -> some View {
        let isSelected = viewModel.selectedLevelId == level.wrappedValue.id
        return VStack(spacing: 8) {
            AppText(level.wrappedValue.name, style: .titleSmall, color: theme.currentTheme.colors.textHeading)
                .frame(maxWidth: .infinity, alignment: .leading)
            AppText(level.wrappedValue.description, style: .labelRegular, color: theme.currentTheme.colors.textHeading)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 16)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(
                    isSelected
                        ? theme.currentTheme.colors.primary
                        : theme.currentTheme.colors.primaryLight,
                    lineWidth: isSelected ? 2 : 1
                )
        )
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation {
                viewModel.selectedLevelId = level.wrappedValue.id
            }
        }
        .matchedGeometryEffect(id: level.wrappedValue.id, in: animation)
    }

    func heading() -> some View {
        VStack(spacing: 20) {
            AppText("¿What is your cooking level?", style: .recipeTitle, color: theme.currentTheme.colors.textHeading)
                .frame(maxWidth: .infinity, alignment: .leading)
            AppText("Please select your cooking level for better recommendations.", style: .labelRegular, color: theme.currentTheme.colors.textHeading)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

// MARK: - Preview
#Preview {
    let sessionRepository = SessionRepositoryImpl()
    let container = OnboardingDIContainer(sessionRepository: sessionRepository)
    CookingLevelView(viewModel: container.makePreferenceViewModel())
        .environmentObject(ThemeManager.create())
        .environmentObject(container.onboardingCoordinator)
}
