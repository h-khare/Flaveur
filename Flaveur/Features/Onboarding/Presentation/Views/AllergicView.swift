//
//  AllergicView.swift
//  Flaveur
//
//  Created by mac on 06/04/26.
//

import SwiftUI

// MARK: - AllergicView
struct AllergicView: View {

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
private extension AllergicView {

    @ViewBuilder
    func contentView() -> some View {
        VStack(spacing: 20) {
            heading()
            mainContent()
        }
        .padding(.horizontal, 36)
    }

    func mainContent() -> some View {
        GeometryReader { geo in
            let spacing: CGFloat = 10
            let totalSpacing = spacing * 2
            let itemWidth = (geo.size.width - totalSpacing) / 3

            ScrollView(showsIndicators: false) {
                LazyVGrid(
                    columns: Array(repeating: GridItem(.fixed(itemWidth)), count: 3),
                    spacing: spacing
                ) {
                    ForEach($viewModel.cuisinesPreference, id: \.id) { item in
                        allergyItem(item, size: itemWidth)
                    }
                }
            }
        }
    }

    func allergyItem(
        _ item: Binding<CuisinesPreferenceModel>,
        size: CGFloat
    ) -> some View {
        VStack(spacing: 8) {
            Image(appImage: .onboarding2)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: size, height: size)
                .clipped()
                .cornerRadius(12)

            AppText(
                item.wrappedValue.name,
                style: .labelMedium,
                color: theme.currentTheme.colors.textHeading
            )
        }
        .matchedGeometryEffect(id: item.wrappedValue.id, in: animation)
    }

    func heading() -> some View {
        VStack(spacing: 20) {
            AppText("¿Do you have any allergies?", style: .recipeTitle, color: theme.currentTheme.colors.textHeading)
                .frame(maxWidth: .infinity, alignment: .leading)
            AppText("Please select any allergies for safer recommendations or you can skip it.", style: .labelRegular, color: theme.currentTheme.colors.textHeading)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

// MARK: - Preview
#Preview {
    let sessionRepository = SessionRepositoryImpl()
    let container = OnboardingDIContainer(sessionRepository: sessionRepository)
    AllergicView(viewModel: container.makePreferenceViewModel())
        .environmentObject(ThemeManager.create())
        .environmentObject(container.onboardingCoordinator)
}
