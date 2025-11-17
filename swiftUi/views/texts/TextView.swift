//
//  TextView.swift
//  swiftUi
//
//  Created by Deorwine 27 on 14/11/25.
//

import SwiftUI

struct TextView: View {
    var body: some View {
        // display a text
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    
        //to make the bolded text,
        Text("Stay Hungry. Stay Foolish.")
            .fontWeight(.bold)
            .foregroundColor(.green) //font color
        
        //to make the bolded text a little bit bigger,
        Text("Stay Hungry. Stay Foolish.")
            .fontWeight(.bold)
            .font(.title)
        
        //to make the bolded text a little bit bigger,
        Text("Stay Hungry. Stay Foolish.")
            .fontWeight(.bold)
            .font(.system(.title, design: .rounded))
        
        //to display a fixed size font
        Text("Stay Hungry. Stay Foolish.")
            .fontWeight(.bold)
            .font(.system(size: 20))
        
        
        ///---------------- text rotation ----------------  ///
        
        // Rotating a text
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .rotationEffect(.degrees(45))
        
        /*By default, the rotation happens around the center of the text view. If you want to rotate
        the text around a specific point (say, the top-left corner), you write the code like this:
         
          pass an extra parameter anchor to specify the point of the rotation */

        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .rotationEffect(.degrees(20), anchor: UnitPoint(x: 0, y: 0))
        
        ///---------------- text rotation ----------------  ///
        
        
        
        
        
        //Working with Multiline Text
        
        //        truncationMode specifies where to truncate the text within the text
        //        view

        Text("Your time is limited, Your time is limited,Your time is limited,Your time is limited,Your time is limited,Your time is limited,Your time is limited,Your time is limited,Your time is ur time is limited,Your time is limited,Your time is limited,Your time is limited,Your time is limited,")
        .fontWeight(.bold)
        .font(.title)
        .foregroundColor(.gray)
        .multilineTextAlignment(.center)  /// To center align the tex
        .lineLimit(3)
        .truncationMode(.head)
        .lineSpacing(10)   //adjust the line spacing
        .shadow(color: .gray, radius: 2, x: 0, y: 15)  // drop shadow effect
    }
}

#Preview {
    TextView()
}
