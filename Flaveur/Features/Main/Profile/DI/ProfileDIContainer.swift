//
//  ProfileDIContainer.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

@MainActor
final class ProfileDIContainer: ObservableObject {

    // MARK: - Dependencies
    private let networkService: NetworkService
    private let sessionRepository: SessionRepository

    // MARK: - Initializer
    init(networkService: NetworkService, sessionRepository: SessionRepository) {
        self.networkService = networkService
        self.sessionRepository = sessionRepository
    }

    // MARK: - Coordinator
    lazy var profileCoordinator: ProfileCoordinator = {
        ProfileCoordinator(container: self)
    }()
}
