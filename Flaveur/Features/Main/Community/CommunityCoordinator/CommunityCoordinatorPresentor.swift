//
//  CommunityCoordinatorPresentor.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

// MARK: - CommunityRoute
enum CommunityRoute: Hashable{
    case community
}

final class CommunityCoordinatorPresentor: ObservableObject{
    
    // MARK: - Properties
    
    @Published var routes = NavigationPath()
    
    // MARK: - Functions
    
    public func push(_ route: CommunityRoute){
        routes.append(route)
    }
    
    public func pop(){
        if routes.isEmpty { return }
        routes.removeLast()
    }
    
    public func popToRoot(){
        if routes.isEmpty { return }
        routes.removeLast(routes.count)
    }
    
    
    @ViewBuilder
    public func build(_ route: CommunityRoute) -> some View{
        switch route{
        case .community:
            Text("Community")
        }
    }
    
}
