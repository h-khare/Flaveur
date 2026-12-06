//
//  CategoryDIContainer.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

// MARK: - CategoryDIContainer
final class CategoryDIContainer: ObservableObject{
    
    // MARK: - Properties
    
    lazy var categoryCoordinatorPresentor: CategoryCoordinatorPresentor = {
        CategoryCoordinatorPresentor()
    }()
}
