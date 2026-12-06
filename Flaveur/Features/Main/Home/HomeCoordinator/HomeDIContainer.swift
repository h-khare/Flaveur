//
//  HomeDIContainer.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

// MARK: - HomeDIContainer
final class HomeDIContainer: ObservableObject{
    
    // MARK: - Properties
    
    /// Instantiate presentor for Home Flow
    lazy var homeCoordinatorPresentor: HomeCoordinatorPresentor = {
        HomeCoordinatorPresentor(container: self)
    }()
}
