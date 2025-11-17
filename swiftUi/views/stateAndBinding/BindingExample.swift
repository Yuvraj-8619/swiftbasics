//
//  BindingExample.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct BindingExample: View {
    @State private var volume = 40

    var body: some View {
        VolumeSlider(value: $volume)
    }
}


struct VolumeSlider: View {
    @Binding var value: Int

    var body: some View {
        Slider(value: .constant(Double(value)))
    }
}
#Preview {
    BindingExample()
}
