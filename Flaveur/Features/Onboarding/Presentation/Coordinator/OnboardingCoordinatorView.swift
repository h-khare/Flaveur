//
//  OnboardingCoordinatorView.swift
//  Flaveur
//
//  Created by mac on 05/04/26.
//

import SwiftUI

struct OnboardingCoordinatorView: View {
    @EnvironmentObject private var coordinator: OnboardingCoordinator

    var body: some View {
        NavigationStack(path: $coordinator.routes) {
            coordinator.build(.onboardFirst)
                .navigationDestination(for: OnboardingRoute.self) { route in
                    coordinator.build(route)
                        .navigationBarBackButtonHidden(true)
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar(.hidden, for: .navigationBar)
                }
        }
        .scrollContentBackground(.hidden)
    }
}
