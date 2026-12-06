//
//  CustomTabBarView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

// MARK: - TabItem
enum TabItem: String, Hashable{
    case home
    case category
    case community
    case profile
}

// MARK: - CustomTabBarView
struct CustomTabBarView<Content: View>: View {
    
    // MARK: - Properties
    @Binding var selection: TabItem
    @State var tabs: [TabItem] = []
    let content: Content
    
    // MARK: - Initialization
    init(selection: Binding<TabItem>, @ViewBuilder content: () -> Content){
        self._selection = selection
        self.content = content()
    }
    
    // MARK: - Body
    var body: some View {
        VStack{
            ZStack{
                content
                    .ignoresSafeArea(edges:[.bottom])
            }
            .overlay(alignment: .bottom) {
                CustomTabView(tabs: tabs, selection: $selection)
            }
        }
        .onPreferenceChange(CustomTabPreferenceKey.self) { value in
            tabs = value
        }
    }
}

struct PreviewProviders: View{
    @State var selection: TabItem = .home
    var body: some View{
        CustomTabBarView(selection: $selection) {
            FirstView()
                .tabBarItem(tab: .home, selection: $selection)
            SecondView()
                .tabBarItem(tab: .community, selection: $selection)
            Color.blue
                .tabBarItem(tab: .category, selection: $selection)
            Color.black
                .tabBarItem(tab: .profile, selection: $selection)
        }
    }
}

struct FirstView: View{
    var body: some View{
        print("First View Render")
        return NavigationStack {
            NavigationLink("First View") {
                Text("Third View")
            }
            .navigationTitle("Home")
            .onScreenAppear {
                print("Home appeared")
            }
        }
        .onPreferenceChange(CustomTabPreferenceKey.self) { value in
            print(value)
        }
    }
}

struct SecondView: View{
    var body: some View{
        print("Second View Render")
        return Text("Second View")
    }
}

#Preview {
    PreviewProviders()
}
