//
//  GradientExample.swift
//  swiftUi
//
//  Created by Deorwine 27 on 11/11/25.
//

import SwiftUI

struct GradientExample: View {
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [
                Color(.systemBlue),
                Color(.systemPink),
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing)
            .ignoresSafeArea(.all,edges: .all)
            
            VStack {
                Image(systemName: "sun.max.fill")
                    .resizable()
                    .renderingMode(.original)
                    .frame(width: 220, height: 220,alignment: .center)
                    .padding()
                Text("sunny!")
                    .font(.system(size: 42, weight: .semibold, design: .default))
                    .foregroundColor(.white)
            }
            Spacer()
            
        }
       
    }
}

#Preview {
    GradientExample()
}
