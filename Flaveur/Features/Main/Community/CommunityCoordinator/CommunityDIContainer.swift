//
//  CommunityDIContainer.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

final class CommunityDIContainer: ObservableObject{
    
    // MARK: - Properties
    lazy var coomunityCoorditorPresentor: CommunityCoordinatorPresentor = {
        CommunityCoordinatorPresentor()
    }()

}
