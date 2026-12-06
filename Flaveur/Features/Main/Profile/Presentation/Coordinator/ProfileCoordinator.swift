//
//  ProfileCoordinator.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

enum ProfileRoute: String, Hashable {
    case profile
}

// MARK: - ProfileCoordinator
@MainActor
final class ProfileCoordinator: Coordinator {

    // MARK: - Properties
    let container: ProfileDIContainer
    @Published var routes = NavigationPath()

    // MARK: - Initialization
    init(container: ProfileDIContainer) {
        self.container = container
    }

    // MARK: - Route Builder
    @ViewBuilder
    func build(_ route: ProfileRoute) -> some View {
        switch route {
        case .profile:
            ProfileView()
        }
    }
}
