//
//  NetworkImageExample.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct NetworkImageExample: View {
    var body: some View {
        AsyncImage(url: URL(string: "https://images.ctfassets.net/xjcz23wx147q/iegram9XLv7h3GemB5vUR/0345811de2da23fafc79bd00b8e5f1c6/Max_Rehkopf_200x200.jpeg")) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()   // Loader while image downloads

                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()

                    case .failure(_):
                        Image(systemName: "exclamationmark.triangle") // Error placeholder
                            .font(.largeTitle)

                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(width: 200, height: 200)
                .clipped()
    }
}

#Preview {
    NetworkImageExample()
}
