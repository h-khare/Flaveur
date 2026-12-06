//
//  MainDIContainer.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

@MainActor
final class MainDIContainer: ObservableObject {

    // MARK: - Core Dependencies
    private let networkService: NetworkService
    private let sessionRepository: SessionRepository

    // MARK: - Initializer
    init(networkService: NetworkService, sessionRepository: SessionRepository) {
        self.networkService = networkService
        self.sessionRepository = sessionRepository
    }

    // MARK: - Coordinators & Child Containers
    lazy var mainCoordinator: MainCoordinator = {
        MainCoordinator(mainContainer: self)
    }()

    lazy var homeDIContainer: HomeDIContainer = {
        HomeDIContainer(networkService: networkService)
    }()

    lazy var communityDIContainer: CommunityDIContainer = {
        CommunityDIContainer(networkService: networkService)
    }()

    lazy var categoryDIContainer: CategoryDIContainer = {
        CategoryDIContainer(networkService: networkService)
    }()

    lazy var profileDIContainer: ProfileDIContainer = {
        ProfileDIContainer(networkService: networkService, sessionRepository: sessionRepository)
    }()
}
