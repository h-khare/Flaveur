//
//  CommunityCoordinatorView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct CommunityCoordinatorView: View {

    // MARK: - Properties
    @EnvironmentObject private var coordinator: CommunityCoordinator

    // MARK: - Body
    var body: some View {
        NavigationStack(path: $coordinator.routes) {
            coordinator.build(.community)
                .navigationDestination(for: CommunityRoute.self) { route in
                    coordinator.build(route)
                }
        }
    }
}

#Preview {
    let container = CommunityDIContainer(networkService: NetworkAssembly.assemble(environment: .production))
    CommunityCoordinatorView()
        .environmentObject(container.communityCoordinator)
}
