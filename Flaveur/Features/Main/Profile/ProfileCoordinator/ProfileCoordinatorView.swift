//
//  ProfileCoordinatorView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct ProfileCoordinatorView: View {
    
    // MARK: - Properties
    @EnvironmentObject private var presentor: ProfileCoordinatorPresentor
    
    var body: some View {
        NavigationStack(path: $presentor.routes) {
            presentor.build(.profile)
                .navigationDestination(for: ProfileRoute.self) { route in
                    presentor.build(route)
                }
        }
    }
}

struct ProfilePreview: View{

    @StateObject var presentor = ProfileCoordinatorPresentor()
    var body: some View{
        ProfileCoordinatorView()
            .environmentObject(presentor)
    }
}

#Preview {
    ProfilePreview()
}
