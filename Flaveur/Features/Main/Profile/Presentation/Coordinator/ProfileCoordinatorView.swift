//
//  ProfileCoordinatorView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct ProfileCoordinatorView: View {

    // MARK: - Properties
    @EnvironmentObject private var coordinator: ProfileCoordinator

    // MARK: - Body
    var body: some View {
        NavigationStack(path: $coordinator.routes) {
            coordinator.build(.profile)
                .navigationDestination(for: ProfileRoute.self) { route in
                    coordinator.build(route)
                }
        }
    }
}

#Preview {
    let container = ProfileDIContainer(
        networkService: NetworkAssembly.assemble(environment: .production),
        sessionRepository: SessionRepositoryImpl()
    )
    ProfileCoordinatorView()
        .environmentObject(container.profileCoordinator)
}
