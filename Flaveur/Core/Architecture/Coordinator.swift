//
//  Coordinator.swift
//  Flaveur
//
//  Created by mac on 05/04/26.
//

import SwiftUI

/// Standard navigation coordinator contract backed by SwiftUI `NavigationPath`.
@MainActor
protocol Coordinator: ObservableObject {
    associatedtype Route: Hashable
    associatedtype Destination: View

    var routes: NavigationPath { get set }

    func push(_ route: Route)
    func pop()
    func popToRoot()
    @ViewBuilder func build(_ route: Route) -> Destination
}

extension Coordinator {
    func push(_ route: Route) {
        routes.append(route)
    }

    func pop() {
        guard !routes.isEmpty else { return }
        routes.removeLast()
    }

    func popToRoot() {
        guard !routes.isEmpty else { return }
        routes.removeLast(routes.count)
    }
}
