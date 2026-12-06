//
//  HomeDIContainer.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

// MARK: - HomeDIContainer
@MainActor
final class HomeDIContainer: ObservableObject {

    // MARK: - Dependencies
    private let networkService: NetworkService

    // MARK: - Initializer
    init(networkService: NetworkService) {
        self.networkService = networkService
    }

    // MARK: - Coordinator
    lazy var homeCoordinator: HomeCoordinator = {
        HomeCoordinator(container: self)
    }()
}
