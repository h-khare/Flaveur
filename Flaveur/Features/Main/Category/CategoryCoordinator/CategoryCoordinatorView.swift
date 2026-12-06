//
//  CategoryCoordinatorView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct CategoryCoordinatorView: View {
    
    // MARK: - Properties
    @EnvironmentObject private var presentor: CategoryCoordinatorPresentor
    
    // MARK: - Body
    var body: some View {
        NavigationStack(path: $presentor.routes) {
            presentor.build(.category)
                .navigationDestination(for: CategoryRoute.self) { route in
                    presentor.build(route)
                }
        }
    }
}

struct CategoryPreview: View{
    @StateObject var presentor = CategoryCoordinatorPresentor()
    var body: some View{
        CategoryCoordinatorView()
            .environmentObject(presentor)
    }
}

#Preview {
    CategoryPreview()
}
