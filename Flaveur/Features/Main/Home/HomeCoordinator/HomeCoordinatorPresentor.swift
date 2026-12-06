//
//  HomeCoordinatorPresentor.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

enum HomeRoute: String, Hashable{
    case home
}

// MARK: - HomeCoordinatorPresentor
final class HomeCoordinatorPresentor: ObservableObject{
    
    // MARK: - Properties
    
    /// Reference to the container instance.
    /// Retain cycles are broken by making this reference clear without duplicate memory constraints.
    let container: HomeDIContainer
    
    /// Centralized navigation state driver bound natively to a SwiftUI NavigationStack.
    @Published var routes = NavigationPath()
    
    // MARK: - Initialization
    
    public init(container: HomeDIContainer) {
        self.container = container
    }
    
    // MARK: - Methods
    
    // MARK: - Navigation Control Engine
    
    /// Appends a target destination route onto the active navigation view hierarchy stack.
    public func push(_ route: HomeRoute){
        routes.append(route)
    }
    
    /// Pops the top element off the active path layout stack array.
    public func pop() {
        if routes.isEmpty { return }
        routes.removeLast()
    }
    
    /// Clears the structural history context completely, snapping the client back to root view constraints.
    public func popToRoot(){
        if routes.isEmpty { return }
        routes.removeLast(routes.count)
    }
    
    // MARK: - View Component Compilation Engine
    
    /// Maps routing definitions cleanly to concrete view definitions.
    /// Utilizing `@ViewBuilder` entirely replaces expensive type-erased `AnyView` wrappers.
    @ViewBuilder
    public func build(_ route: HomeRoute) -> some View{
        switch route{
        case .home:
            Text("Home View")
        }
    }
}
