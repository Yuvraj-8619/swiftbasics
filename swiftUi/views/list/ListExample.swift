//
//  List.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct ListExample: View {
    let fruits = ["Apple", "Banana", "Mango", "Orange"]
    var body: some View {
        VStack {
            List {
                        Text("Apple")
                        Text("Banana")
                        Text("Orange")
                    }
        }
        
        // dynamic
        List {
                    ForEach(fruits, id: \.self) { fruit in
                        Text(fruit)
                    }
                }
        
        /// custom  row
        List(0..<10) { _ in
                   ComplexRow()
               }
    }
}

struct ComplexRow: View {
    var body: some View {
        HStack(alignment: .top) {
            
            Image("profilepic"  )
                .resizable()
                .frame(width: 60, height: 60)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 6) {
                Text("John Doe")
                    .font(.headline)
                Text("This is a sample description text for the row.")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    ListExample()
}
