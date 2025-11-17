//
//  alertModalsFloatingButtonsExample.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct alertModalsFloatingButtonsExample: View {
    // State variables to control the modal and alert
        @State private var showModal = false
        @State private var showAlert = false
    
    var body: some View {
        ZStack {
                   
                   // Main Screen
                   VStack {
                       Text("Home Screen")
                           .font(.largeTitle)
                           .padding()
                       
                       Button("Show Alert") {
                           showAlert = true
                       }
                       .padding()
                   }
                   
                   // Floating Button
                   VStack {
                       Spacer()            // Push button to bottom
                       HStack {
                           Spacer()        // Push to right
                           
                           Button(action: {
                               showModal = true   // Open modal sheet
                           }) {
                               Image(systemName: "plus")
                                   .font(.system(size: 28))
                                   .foregroundColor(.white)
                                   .padding()
                                   .background(Color.blue)
                                   .clipShape(Circle())
                                   .shadow(radius: 5)
                           }
                           .padding()
                       }
                   }
               }
               // Modal View (Sheet)
               .sheet(isPresented: $showModal) {
                   ModalExampleView()
               }
               
               // Alert
               .alert("This is an alert!", isPresented: $showAlert) {
                   Button("OK", role: .cancel) {}
               }
    }
}
struct ModalExampleView: View {
    var body: some View {
        VStack {
            Text("This is a Modal View")
                .font(.title)
                .padding()
            
            Text("Presented using .sheet()")
                .foregroundColor(.gray)
        }
    }
}
#Preview {
    alertModalsFloatingButtonsExample()
}
