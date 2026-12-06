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
    @EnvironmentObject private var presentor: HomeCoordinatorPresentor
    
    // MARK: - Body
    var body: some View {
        NavigationStack(path: $presentor.routes) {
            presentor.build(.home)
                .navigationDestination(for: HomeRoute.self) { route in
                    presentor.build(route)
                        .navigationBarBackButtonHidden(true)
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar(.hidden, for: .navigationBar)
                }
        }
    }
}

// MARK: - Preview

struct HomePreview: View{
    
    @StateObject var presentor = HomeCoordinatorPresentor(container: HomeDIContainer())
    var body: some View{
        HomeCoordinatorView()
            .environmentObject(presentor)
    }
}

#Preview {
    HomePreview()
}
