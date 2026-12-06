//
//  MainCoordinator.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

@MainActor
final class MainCoordinator: ObservableObject {

    // MARK: - Properties
    let mainContainer: MainDIContainer
    @Published var selection: TabItem = .home

    // MARK: - Initializer
    init(mainContainer: MainDIContainer) {
        self.mainContainer = mainContainer
    }
}
