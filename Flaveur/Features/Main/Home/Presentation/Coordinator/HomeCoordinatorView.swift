//
//  HomeCoordinatorView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

// MARK: - HomeCoordinatorView
struct HomeCoordinatorView: View {

    // MARK: - Properties
    @EnvironmentObject private var coordinator: HomeCoordinator

    // MARK: - Body
    var body: some View {
        NavigationStack(path: $coordinator.routes) {
            coordinator.build(.home)
                .navigationDestination(for: HomeRoute.self) { route in
                    coordinator.build(route)
                        .navigationBarBackButtonHidden(true)
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar(.hidden, for: .navigationBar)
                }
        }
    }
}

#Preview {
    let container = HomeDIContainer(networkService: NetworkAssembly.assemble(environment: .production))
    HomeCoordinatorView()
        .environmentObject(container.homeCoordinator)
}
