//
//  MainCoordinatorPresentor.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import Foundation

final class MainCoordinatorPresentor: ObservableObject{
    
    // MARK: - Properties
    
    let mainContainer: MainDIContainer
    
    @Published var selection: TabItem = .home
    
    init(mainContainer: MainDIContainer) {
        self.mainContainer = mainContainer
    }
}
