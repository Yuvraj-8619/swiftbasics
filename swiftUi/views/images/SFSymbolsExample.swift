//
//  SFSymbolsExample.swift
//  swiftUi
//
//  Created by Deorwine 27 on 14/11/25.
//

import SwiftUI

struct SFSymbolsExample: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("SF Symbols")
                .font(.title).bold()

            // Basic filled star
            Image(systemName: "star.fill")
                .font(.system(size: 48))         // scale by font
                .foregroundColor(.yellow)       // color for monochrome symbol

            // Symbol with hierarchical rendering and larger weight
            Image(systemName: "heart.circle")
                .font(.system(size: 60, weight: .semibold))
                .symbolRenderingMode(.hierarchical)
                .foregroundColor(.red)

            // Multicolor symbol (if symbol supports it)
            Image(systemName: "person.crop.circle.fill.badge.checkmark")
                .font(.system(size: 56))
                .symbolRenderingMode(.multicolor)
        }
        .padding()
    }
}
