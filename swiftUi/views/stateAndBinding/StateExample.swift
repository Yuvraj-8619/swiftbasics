//
//  StateExample.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct StateExample: View {
    ///@State is a property wrapper used for storing values that can change over time.
    @State private var isPlaying = false
    var body: some View {
        Button(isPlaying ? "on" : "false") {
            isPlaying.toggle()
        }
    }
}

#Preview {
    StateExample()
}
