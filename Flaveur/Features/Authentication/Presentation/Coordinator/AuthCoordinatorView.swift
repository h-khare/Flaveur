//
//  AuthCoordinatorView.swift
//  Flaveur
//
//  Created by mac on 24/05/26.
//

import SwiftUI

struct AuthCoordinatorView: View {
    @EnvironmentObject private var coordinator: AuthCoordinator

    var body: some View {
        NavigationStack(path: $coordinator.routes) {
            coordinator.build(.login)
                .toolbar(.hidden, for: .navigationBar)
                .navigationDestination(for: AuthRoute.self) { route in
                    coordinator.build(route)
                        .navigationBarTitleDisplayMode(.inline)
                }
        }
        .environmentObject(coordinator)
    }
}

#Preview {
    let sessionRepository = SessionRepositoryImpl()
    let container = AuthDIContainer(
        networkService: NetworkAssembly.assemble(environment: .production),
        sessionRepository: sessionRepository
    )
    AuthCoordinatorView()
        .environmentObject(container.authCoordinator)
}
