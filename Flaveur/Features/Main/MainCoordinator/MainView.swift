//
//  MainView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct MainView: View {
    
    // MARK: - Properties
    @EnvironmentObject private var presentor: MainCoordinatorPresentor
    @EnvironmentObject private var container: MainDIContainer
    
    // MARK: - Body
    var body: some View{
        /// App Tab bar
        CustomTabBarView(selection: $presentor.selection) {
            HomeCoordinatorView()
                .environmentObject(container.homeDIContainer.homeCoordinatorPresentor)
                .tabBarItem(tab: .home, selection: $presentor.selection)
            CommunityCoordinatorView()
                .environmentObject(container.communityDIContainer.coomunityCoorditorPresentor)
                .tabBarItem(tab: .community, selection: $presentor.selection)
            CategoryCoordinatorView()
                .environmentObject(container.categoryDIConatiner.categoryCoordinatorPresentor)
                .tabBarItem(tab: .category, selection: $presentor.selection)
            ProfileCoordinatorView()
                .environmentObject(container.profileDIContainer.profileCoordinatorPresentor)
                .tabBarItem(tab: .profile, selection: $presentor.selection)
        }
    }
}

struct MainPreview: View {
    @StateObject var presentor = MainCoordinatorPresentor(mainContainer: MainDIContainer())
    @StateObject var container = MainDIContainer()
    var body: some View {
        MainView()
            .environmentObject(presentor)
            .environmentObject(container)
    }
}

#Preview {
    MainPreview()
}
