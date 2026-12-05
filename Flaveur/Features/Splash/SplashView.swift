//
//  SplashView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct SplashView: View {
    
    // MARK: - Properties
    var body: some View {
        content()
            .ignoresSafeArea()
    }
    
    private func content() -> some View{
        Image(.splash)
            .resizable()
    }
}

#Preview {
    SplashView()
}
