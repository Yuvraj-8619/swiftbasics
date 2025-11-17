//
//  customTextView.swift
//  swiftUi
//
//  Created by Deorwine 27 on 14/11/25.
//

import SwiftUI

struct customTextView: View {
    var body: some View {
        // custom font Nunito
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .font(.custom("Nunito", size: 25))
        
        
        /// text with  hyperlink To use Markdown for rending text
        Text(.init("**This is how you bold a text**. *This is how you make text italic.* You can [click this link](https://www.appcoda.com) to go to appcoda.com"))
            .font(.title)

    }
}

#Preview {
    customTextView()
}
