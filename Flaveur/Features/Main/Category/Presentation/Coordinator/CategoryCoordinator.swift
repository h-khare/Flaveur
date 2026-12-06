//
//  CategoryCoordinator.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

enum CategoryRoute: String, Hashable {
    case category
}

// MARK: - CategoryCoordinator
@MainActor
final class CategoryCoordinator: Coordinator {

    // MARK: - Properties
    let container: CategoryDIContainer
    @Published var routes = NavigationPath()

    // MARK: - Initialization
    init(container: CategoryDIContainer) {
        self.container = container
    }

    // MARK: - Route Builder
    @ViewBuilder
    func build(_ route: CategoryRoute) -> some View {
        switch route {
        case .category:
            CategoryView()
        }
    }
}
