//
//  CustomTabView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct CustomTabView: View{
    
    // MARK: - Properties
    var tabs: [TabItem]
    @Binding var selection: TabItem
    @Namespace private var tabNamespace
    
    // MARK: - Body
    var body: some View{
        HStack{
            ForEach(tabs, id: \.self){ tab in
                tabItem(tab: tab)
            }
        }.padding(.horizontal, 16)
        .background(
            RoundedRectangle(cornerRadius: 100)
                .fill(.primaryDark)
                .frame(height: 56)
        )
    }
    
    /// Tab item element UI for tab bar
    /// - Parameters :
    ///  - tab: TabItem represent the item for each tab
    /// - Returns: Returns a View 
    private func tabItem(tab: TabItem) -> some View{
        Button{
            withAnimation {
                selection = tab
            }
        } label:{
            VStack{
                Image(appImage: AppImage(rawValue: tab.rawValue) ?? .home)
                    .resizable()
                    .frame(width: tab == .profile ? 22 : 27, height: 27)
                    .overlay(alignment: .bottom){
                        if selection == tab{
                            RoundedRectangle(cornerRadius: 1)
                                .fill(.white)
                                .frame(height: 1.8)
                                .offset(y: 3)
                                .matchedGeometryEffect(id: "ACTIVE_TAB_INDICATOR", in: tabNamespace)
                        }
                    }
            }.padding(.horizontal, 16)
        }
    }
}

#Preview {
    CustomTabView(tabs: [.home, .profile, .community], selection: .constant(.home))
}
