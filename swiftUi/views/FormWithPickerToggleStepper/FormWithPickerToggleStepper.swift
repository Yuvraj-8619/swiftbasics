//
//  FormWithPickerToggleStepper.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct FormWithPickerToggleStepperExample: View {
    @State private var userName = ""
        @State private var selectedColor = "Red"
        @State private var notificationsEnabled = false
        @State private var age = 18

        let colors = ["Red", "Green", "Blue", "Yellow"]
    var body: some View {
        NavigationView {
                   Form {

                       // MARK: - PERSONAL INFO
                       Section(header: Text("Personal Info")) {
                           TextField("Enter your name", text: $userName)

                           Stepper("Age: \(age)", value: $age, in: 1...100)
                       }

                       // MARK: - PREFERENCES
                       Section(header: Text("Preferences")) {

                           Picker("Favorite Color", selection: $selectedColor) {
                               ForEach(colors, id: \.self) { color in
                                   Text(color)
                               }
                           }

                           Toggle("Enable Notifications", isOn: $notificationsEnabled)
                       }

                   }
                   .navigationTitle("User Form")
               }
    }
}

#Preview {
    FormWithPickerToggleStepperExample()
}
