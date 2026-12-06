//
//  HomeView.swift
//  Flaveur
//
//  Created by Harsh Khare on 06/12/26.
//

import SwiftUI

struct HomeView: View {
    
    // MARK: - Properties
    @State var foodCategories: [String] = ["Breakfast", "Lunch", "Dinner", "Vegan", "Meal", "Non Vegiterian"]
    @State var selectedCategory: String = "Breakfast"
    @Namespace var categoryNamespace
    
    // MARK: - Body
    var body: some View {
        content()
    }
    
    private func content() -> some View{
        VStack{
            header()
            foodCategory()
            ScrollView{
                
            }
        }
    }
}

// MARK: - Extension HomeView
extension HomeView{
    
    /// Header View to display user name & greet
    private func header() -> some View{
        HStack{
            VStack(alignment: .leading){
                AppText("Hi! Harsh", style: .headlineSmall, color: .cardRed)
                AppText("What are you cooking today", style: .labelRegular, color: .textPrimary)
            }
            Spacer()
            HStack(spacing: 5){
                
                Button{
                    
                } label:{
                    Image(.notification)
                }
                
                
                Button{
                    
                } label:{
                    Image(.search)
                }
            }
        }
        .padding(.horizontal, 28)
    }
    
    
    private func foodCategory() -> some View{
        ScrollView(.horizontal, showsIndicators: false){
            HStack(spacing: 14){
                ForEach(foodCategories, id:\.self) { category in
                    AppText(category, style: .ingredientName, color: selectedCategory == category ? .white : .primaryDark)
                        .padding(.vertical, 5)
                        .padding(.horizontal, selectedCategory == category ? 9 : 0)
                        .background{
                            if selectedCategory == category {
                                RoundedRectangle(cornerRadius: 100)
                                    .fill(.primaryDark)
                                    .matchedGeometryEffect(id: "CATEGORY_PILL", in: categoryNamespace)
                            }
                        }
                        .contentShape(Capsule())
                        .onTapGesture {
                            withAnimation {
                                selectedCategory = category
                            }
                        }
                }
            }
        }.padding(.vertical,8)
            .padding(.horizontal, 28)
    }
    
    private func categoryCard() -> some View{
        Text("")
    }
}

#Preview {
    HomeView()
}
