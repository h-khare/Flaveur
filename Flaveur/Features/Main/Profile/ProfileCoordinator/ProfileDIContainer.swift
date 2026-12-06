//
//  ProfileDIContainer.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

final class ProfileDIContainer: ObservableObject{
    
    // MARK: Properties
    
    lazy var profileCoordinatorPresentor: ProfileCoordinatorPresentor = {
        ProfileCoordinatorPresentor()
    }()
}
