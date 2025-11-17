//
//  cardView.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct CardView: View {
    let image: String
    let title: String
    let subtitle: String
    var body: some View {
        // Card
        ZStack(alignment: .bottomLeading) {
                    Image(image)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 220)          // fixed height for card
                        .clipped()
                    
                    // Gradient overlay to improve text readability
                    LinearGradient(
                        gradient: Gradient(colors: [Color.black.opacity(0.0), Color.black.opacity(0.65)]),
                        startPoint: .center,
                        endPoint: .bottom
                    )
                    .frame(height: 100)
                    .clipped()
                    .frame(maxWidth: .infinity, alignment: .bottom)
                    
                    // Text content
                    VStack(alignment: .leading, spacing: 4) {
                        Text("title")
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(2)
                        Text("subtitle")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.85))
                    }
                    .padding(12)
                }
                .background(Color.gray) // placeholder color while image loads
                .cornerRadius(14)
                .shadow(color: Color.black.opacity(0.2), radius: 6, x: 0, y: 4)
    }
}

#Preview {
    CardView(image: "",title: "Title", subtitle: "Subtitle")
}
