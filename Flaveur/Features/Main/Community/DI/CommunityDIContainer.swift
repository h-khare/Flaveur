//
//  CommunityDIContainer.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

@MainActor
final class CommunityDIContainer: ObservableObject {

    // MARK: - Dependencies
    private let networkService: NetworkService

    // MARK: - Initializer
    init(networkService: NetworkService) {
        self.networkService = networkService
    }

    // MARK: - Coordinator
    lazy var communityCoordinator: CommunityCoordinator = {
        CommunityCoordinator(container: self)
    }()
}
