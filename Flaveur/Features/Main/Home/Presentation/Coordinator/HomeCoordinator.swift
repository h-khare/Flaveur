//
//  HomeCoordinator.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

enum HomeRoute: String, Hashable {
    case home
}

// MARK: - HomeCoordinator
@MainActor
final class HomeCoordinator: Coordinator {

    // MARK: - Properties
    let container: HomeDIContainer
    @Published var routes = NavigationPath()

    // MARK: - Initialization
    init(container: HomeDIContainer) {
        self.container = container
    }

    // MARK: - Route Builder
    @ViewBuilder
    func build(_ route: HomeRoute) -> some View {
        switch route {
        case .home:
            HomeView()
        }
    }
}
