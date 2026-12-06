//
//  MainView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct MainView: View {

    // MARK: - Properties
    @EnvironmentObject private var coordinator: MainCoordinator
    @EnvironmentObject private var container: MainDIContainer

    // MARK: - Body
    var body: some View {
        CustomTabBarView(selection: $coordinator.selection) {
            HomeCoordinatorView()
                .environmentObject(container.homeDIContainer.homeCoordinator)
                .tabBarItem(tab: .home, selection: $coordinator.selection)

            CommunityCoordinatorView()
                .environmentObject(container.communityDIContainer.communityCoordinator)
                .tabBarItem(tab: .community, selection: $coordinator.selection)

            CategoryCoordinatorView()
                .environmentObject(container.categoryDIContainer.categoryCoordinator)
                .tabBarItem(tab: .category, selection: $coordinator.selection)

            ProfileCoordinatorView()
                .environmentObject(container.profileDIContainer.profileCoordinator)
                .tabBarItem(tab: .profile, selection: $coordinator.selection)
        }
    }
}

#Preview {
    let container = MainDIContainer(
        networkService: NetworkAssembly.assemble(environment: .production),
        sessionRepository: SessionRepositoryImpl()
    )
    MainView()
        .environmentObject(container.mainCoordinator)
        .environmentObject(container)
}
