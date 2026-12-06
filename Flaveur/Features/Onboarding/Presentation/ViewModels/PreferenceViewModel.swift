//
//  PreferenceViewModel.swift
//  Flaveur
//
//  Created by mac on 05/04/26.
//

import Foundation

enum PreferenceSteps: String, CaseIterable {
    case cookingLevel
    case preferences
    case allergic
}

// MARK: - PreferenceViewModel
@MainActor
final class PreferenceViewModel: ObservableObject {

    // MARK: - Properties
    @Published var preferenceStep: PreferenceSteps = .cookingLevel
    @Published var cookingLevels: [CookingLevelModel] = []
    @Published var cuisinesPreference: [CuisinesPreferenceModel] = []
    @Published var selectedLevelId: Int?

    private let sessionRepository: SessionRepository

    // MARK: - Initializer
    init(sessionRepository: SessionRepository) {
        self.sessionRepository = sessionRepository

        cookingLevels = [
            CookingLevelModel(id: 1, name: "Beginner", description: "Just starting out"),
            CookingLevelModel(id: 2, name: "Novice", description: "Basic cooking skills"),
            CookingLevelModel(id: 3, name: "Intermediate", description: "Can follow recipes"),
            CookingLevelModel(id: 4, name: "Advanced", description: "Comfortable cooking"),
            CookingLevelModel(id: 5, name: "Expert", description: "Experienced chef"),
            CookingLevelModel(id: 6, name: "Home Cook", description: "Cooks regularly"),
            CookingLevelModel(id: 7, name: "Food Lover", description: "Enjoys cooking & eating"),
            CookingLevelModel(id: 8, name: "Baker", description: "Specializes in baking"),
            CookingLevelModel(id: 9, name: "Grill Master", description: "Loves grilling"),
            CookingLevelModel(id: 10, name: "Professional", description: "Works in kitchen")
        ]

        cuisinesPreference = [
            .init(id: 1, name: "Italian", image: "italian"),
            .init(id: 2, name: "Chinese", image: "chinese"),
            .init(id: 3, name: "Indian", image: "indian"),
            .init(id: 4, name: "Mexican", image: "mexican"),
            .init(id: 5, name: "Thai", image: "thai"),
            .init(id: 6, name: "Japanese", image: "japanese"),
            .init(id: 7, name: "Korean", image: "korean"),
            .init(id: 8, name: "French", image: "french"),
            .init(id: 9, name: "Spanish", image: "spanish"),
            .init(id: 10, name: "Greek", image: "greek"),
            .init(id: 11, name: "Mediterranean", image: "mediterranean"),
            .init(id: 12, name: "American", image: "american"),
            .init(id: 13, name: "Vietnamese", image: "vietnamese"),
            .init(id: 14, name: "Turkish", image: "turkish"),
            .init(id: 15, name: "Lebanese", image: "lebanese"),
            .init(id: 16, name: "Brazilian", image: "brazilian"),
            .init(id: 17, name: "Caribbean", image: "caribbean"),
            .init(id: 18, name: "German", image: "german"),
            .init(id: 19, name: "British", image: "british"),
            .init(id: 20, name: "African", image: "african")
        ]
    }

    // MARK: - Actions
    func completeOnboarding() {
        sessionRepository.setOnboarded(true)
    }
}
