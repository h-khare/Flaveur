//
//  CategoryCoordinatorPresentor.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

enum CategoryRoute: String, Hashable{
    case category
}

final class CategoryCoordinatorPresentor: ObservableObject{
    
    // MARK: - Properties
    @Published var routes = NavigationPath()
    
    public func push(_ route: CategoryRoute) {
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
    func build(_ route: CategoryRoute) -> some View{
        switch route{
        case .category:
            Text("Category")
        }
    }
}
