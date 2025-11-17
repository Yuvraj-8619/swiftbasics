//
//  Stack example.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct StackExample: View {
    var body: some View {
        VStack {
            Text("Vertical Stack")
            VStack {
                Text("1")
                Text("2")
                Text("3")
            }
            
            Text("Horizontal Stack")
            HStack {
                Text("1")
                Text("2")
                Text("3")
            }
            
            Text("ZStack (Overlapping Stack)")
            ZStack {
                
                Color.gray.opacity(0.2)   // background
                
                // Center (default)
                Text("Center")
                    .font(.title)
                    .bold()
                
                // Top
                Text("Top")
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    .padding(.top, 20)
                
                // Bottom
                Text("Bottom")
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                    .padding(.bottom, 20)
                
                // Left
                Text("Left")
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                    .padding(.leading, 20)
                
                // Right
                Text("Right")
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing)
                    .padding(.trailing, 20)
                
                
                 // Custom Offset Example
                 Text("Custom Offset")
                     .offset(x: 70, y: 70)   // <-- Offset added here
                     .foregroundColor(.red)
            }
            .frame(height: 300)
            .border(Color.black)
        }
    }
}

#Preview {
    StackExample()
}
