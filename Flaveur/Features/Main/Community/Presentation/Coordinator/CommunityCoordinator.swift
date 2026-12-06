//
//  CommunityCoordinator.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

// MARK: - CommunityRoute
enum CommunityRoute: Hashable {
    case community
}

// MARK: - CommunityCoordinator
@MainActor
final class CommunityCoordinator: Coordinator {

    // MARK: - Properties
    let container: CommunityDIContainer
    @Published var routes = NavigationPath()

    // MARK: - Initialization
    init(container: CommunityDIContainer) {
        self.container = container
    }

    // MARK: - Route Builder
    @ViewBuilder
    func build(_ route: CommunityRoute) -> some View {
        switch route {
        case .community:
            CommunityView()
        }
    }
}
