//
//  CommunityCoordinatorView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct CommunityCoordinatorView: View{
    
    // MARK: - Properties
    @EnvironmentObject private var presentor: CommunityCoordinatorPresentor
    
    // MARK: - Body
    var body: some View{
        NavigationStack(path: $presentor.routes) {
            presentor.build(.community)
                .navigationDestination(for: CommunityRoute.self) { route in
                    presentor.build(.community)
                }
        }
    }
}

