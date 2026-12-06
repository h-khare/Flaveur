//
//  ProfileCoordinatorPresentor.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

enum ProfileRoute: String, Hashable{
    case profile
}

final class ProfileCoordinatorPresentor: ObservableObject {
    
    // MARK: - Properites
    @Published var routes = NavigationPath()
    
    // MARK: - Function
    func push(_ route: ProfileRoute){
        routes.append(route)
    }
    
    func pop(){
        if routes.isEmpty { return }
        routes.removeLast()
    }
    
    func popToRoot(){
        if routes.isEmpty { return }
        routes.removeLast(routes.count)
    }
    
    @ViewBuilder
    func build(_ route: ProfileRoute) -> some View{
        switch route{
        case .profile:
            Text("Profile View")
        }
    }
}
