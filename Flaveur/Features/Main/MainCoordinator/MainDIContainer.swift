//
//  MainDIContainer.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

final class MainDIContainer: ObservableObject{
    
    // MARK: - Properties
    lazy var mainCoordinatorPresentor: MainCoordinatorPresentor = {
        MainCoordinatorPresentor(mainContainer: self)
    }()
    
    lazy var homeDIContainer: HomeDIContainer = {
        HomeDIContainer()
    }()
    
    lazy var communityDIContainer: CommunityDIContainer = {
        CommunityDIContainer()
    }()
    
    lazy var categoryDIConatiner: CategoryDIContainer = {
        CategoryDIContainer()
    }()
    
    lazy var profileDIContainer: ProfileDIContainer = {
        ProfileDIContainer()
    }()
    
    
    // MARK: - Functions
}
