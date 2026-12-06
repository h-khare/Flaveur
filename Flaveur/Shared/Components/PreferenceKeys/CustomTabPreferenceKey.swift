//
//  CustomTabPreferenceKey.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

// MARK: - CustomTabPreferenceKey
struct CustomTabPreferenceKey: PreferenceKey{
    
    // MARK: - Properties
    static var defaultValue: [TabItem] = []
    
    // MARK: - Methods
    static func reduce(value: inout [TabItem], nextValue: () -> [TabItem]) {
        value += nextValue()
    }
}
