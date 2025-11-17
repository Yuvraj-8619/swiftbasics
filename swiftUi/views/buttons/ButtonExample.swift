//
//  ButtonExample.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct ButtonExample: View {
    var body: some View {
        VStack{
            Text("Buttons")
            Button(action: {
            print("Hello World tapped!")
            }) {
                Text("Hello World")
                .padding() // 1. Add the paddings
                .background(Color.purple) // 2. Change the background color to purple including the padding
                .foregroundColor(.white) // 3. Set the foreground/font color to white
                .font(.title) // 4. Change the font type
                
            }
            
            /// border buttons
            Text("border Buttons")
            Button(action: {
            print("Hello World tapped!")
            }) {
                Text("Hello World")
                .padding() // 1. Add the paddings
                .foregroundColor(.purple) // 3. Set the foreground/font color to white
                .border(Color.purple, width: 5)
                .font(.title) // 4. Change the font type
                
            }
            
            /// rounded corner  buttons
            Text("Rounded Corner Buttons")
            Button(action: {
            print("Hello World tapped!")
            }) {
                Text("Hello World")
                .padding() // 1. Add the paddings
                .foregroundColor(.purple) // 3. Set the foreground/font color to white
                .border(Color.purple, width: 5)
                .font(.title) // 4. Change the font type
                .cornerRadius(40)
                
            }
        }
        
    }
}

#Preview {
    ButtonExample()
}
