//
//  FlaveurApp.swift
//  Flaveur
//
//  Created by mac on 08/03/26.
//

import SwiftUI

@main
struct FlaveurApp: App {

    // MARK: - Properties
    @StateObject private var themeManager = ThemeManager.create()
    @StateObject private var container = AppDIContainer()

    private var colorScheme: SwiftUI.ColorScheme? {
        switch themeManager.appColorScheme {
        case .system:
            return nil
        case .light:
            return .light
        case .dark:
            return .dark
        }
    }

    // MARK: - Body
    var body: some Scene {
        WindowGroup {
            AppCoordinatorView()
                .environmentObject(themeManager)
                .environmentObject(container)
                .environmentObject(container.appCoordinator)
                .environment(\.themeManager, themeManager)
                .environment(\.theme, themeManager.currentTheme)
                .preferredColorScheme(colorScheme)
        }
    }
}

#Preview {
    let themeManager = ThemeManager.create()
    let container = AppDIContainer()
    AppCoordinatorView()
        .environmentObject(themeManager)
        .environmentObject(container)
        .environmentObject(container.appCoordinator)
        .environment(\.themeManager, themeManager)
        .environment(\.theme, themeManager.currentTheme)
}
