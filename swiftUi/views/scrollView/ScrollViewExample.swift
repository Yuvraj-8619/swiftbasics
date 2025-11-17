//
//  ScrollView.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct ScrollViewExample: View {
    let cards = [
        ["imageName": "profilepic", "title": "Golden Gate Bridge", "subtitle": "San Francisco"],
        ["imageName": "profilepic", "title": "Mount Fuji", "subtitle": "Japan"],
        ["imageName": "profilepic", "title": "Desert Dunes", "subtitle": "Sahara Desert"],
        ["imageName": "profilepic", "title": "City Lights", "subtitle": "Tokyo"],
        ["imageName": "profilepic", "title": "Mountain Lake", "subtitle": "Switzerland"]
    ]
    @State private var selection: Int = 0
    var body: some View {
        
        // simple Scrollable
        VStack {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(cards.indices,id: \.self) { index in
                        let card = cards[index]
                        CardView(image: card["imageName"] ?? "", title: card["title"] ?? "", subtitle: card["subtitle"] ?? "")
                            .frame(width: 300) // control width of each card
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                
            }
        }
        
    
        /// snapping/paging — TabView
        
        TabView(selection: $selection) {
                    ForEach(Array(cards.indices), id: \.self) { index in
                        let card = cards[index]
                        CardView(image: card["imageName"] ?? "", title: card["title"] ?? "", subtitle: card["subtitle"] ?? "")
                            .frame(width: UIScreen.main.bounds.width * 0.85, height: 300)
                            .cornerRadius(14)
                            .padding(.vertical, 24)
                            .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
        
        
       
    }
}

#Preview {
    ScrollViewExample()
}
