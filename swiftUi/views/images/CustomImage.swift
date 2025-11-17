//
//  CustomImage.swift
//  swiftUi
//
//  Created by Deorwine 27 on 14/11/25.
//

import SwiftUI

struct CustomImage: View {
    var body: some View {
        VStack(spacing: 12) {
                    Text("From Assets.xcassets")
                        .font(.headline)

//                    // Simple image (intrinsic size)
//                    Image("profilepic")
//                        .clipShape(RoundedRectangle(cornerRadius: 8))
//                        .shadow(radius: 4)
//
//                    Text("The image above is shown at its intrinsic size.")
//                        .font(.caption)
            
            // Fit: whole image visible, may not fill the frame
                        Image("profilepic")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 180, height: 120)
                            .border(Color.gray.opacity(0.5))

                        // Fill: frame filled, image may be cropped
                        Image("profilepic")
                            .resizable()
                            .scaledToFill()       // fills frame
                            .frame(width: 180, height: 120)
                            .clipped()            // important to remove overflow

                        // Keep aspectRatio manually and use frame
                        Image("profilepic")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 120)
            
            
            
            

                }
                .padding()
    }
}

#Preview {
    CustomImage()
}

//Important modifiers:
//
//.resizable() — makes the image scalable.
//
//.aspectRatio(contentMode: .fit) — keeps aspect ratio and fits within the frame (no cropping).
//
//.aspectRatio(contentMode: .fill) — fills the frame and may crop.
//
//.scaledToFit() / .scaledToFill() — shorthand equivalents for .aspectRatio(...).
//
//.frame(width: , height:) — final size.
//
//.clipped() — cut off overflow after using .fill().
