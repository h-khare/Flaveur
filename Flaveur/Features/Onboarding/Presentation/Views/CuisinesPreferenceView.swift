//
//  CuisinesPreferenceView.swift
//  Flaveur
//
//  Created by mac on 06/04/26.
//

import SwiftUI

// MARK: - CuisinesPreferenceView
struct CuisinesPreferenceView: View {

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
private extension CuisinesPreferenceView {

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
                        cuisineItem(item, size: itemWidth)
                    }
                }
            }
        }
    }

    func cuisineItem(
        _ item: Binding<CuisinesPreferenceModel>,
        size: CGFloat
    ) -> some View {
        VStack(spacing: 8) {
            Image(appImage: .onboarding1)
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
            AppText("Select your cuisines preferences", style: .recipeTitle, color: theme.currentTheme.colors.textHeading)
                .frame(maxWidth: .infinity, alignment: .leading)
            AppText("Please select your cuisines preferences for better recommendations or you can skip it.", style: .labelRegular, color: theme.currentTheme.colors.textHeading)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

// MARK: - Preview
#Preview {
    let sessionRepository = SessionRepositoryImpl()
    let container = OnboardingDIContainer(sessionRepository: sessionRepository)
    CuisinesPreferenceView(viewModel: container.makePreferenceViewModel())
        .environmentObject(ThemeManager.create())
        .environmentObject(container.onboardingCoordinator)
}
