//
//  TabBarItemModifier.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

// MARK: - TabBarItemModifier
struct TabBarItemModifier: ViewModifier{
    
    // MARK: - Properties
    let tab: TabItem
    @Binding var selection: TabItem
    
    // MARK: - Properties
    func body(content: Content) -> some View {
        let isSelected = (selection == tab)
        content
            .opacity(selection == tab ? 1 : 0)
            .allowsHitTesting(isSelected)
            .accessibilityHidden(!isSelected)
            .preference(key: CustomTabPreferenceKey.self, value: [tab])
    }
}
