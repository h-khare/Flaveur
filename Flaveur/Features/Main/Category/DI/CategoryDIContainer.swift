//
//  CategoryDIContainer.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

// MARK: - CategoryDIContainer
@MainActor
final class CategoryDIContainer: ObservableObject {

    // MARK: - Dependencies
    private let networkService: NetworkService

    // MARK: - Initializer
    init(networkService: NetworkService) {
        self.networkService = networkService
    }

    // MARK: - Coordinator
    lazy var categoryCoordinator: CategoryCoordinator = {
        CategoryCoordinator(container: self)
    }()
}
