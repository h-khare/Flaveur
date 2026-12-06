//
//  CategoryCoordinatorView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct CategoryCoordinatorView: View {

    // MARK: - Properties
    @EnvironmentObject private var coordinator: CategoryCoordinator

    // MARK: - Body
    var body: some View {
        NavigationStack(path: $coordinator.routes) {
            coordinator.build(.category)
                .navigationDestination(for: CategoryRoute.self) { route in
                    coordinator.build(route)
                }
        }
    }
}

#Preview {
    let container = CategoryDIContainer(networkService: NetworkAssembly.assemble(environment: .production))
    CategoryCoordinatorView()
        .environmentObject(container.categoryCoordinator)
}
