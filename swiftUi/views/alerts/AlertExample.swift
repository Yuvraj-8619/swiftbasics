//
//  alert.swift
//  swiftUi
//
//  Created by Deorwine 27 on 11/11/25.
//

import SwiftUI

struct AlertExample: View {
    @State private var showAlert = false
    var body: some View {
        VStack  {
            Button(action: {
                // show alert
                self.showAlert = true
            }, label: {
                Text("Show Alert")
                    .foregroundColor(.white)
                    .bold()
                    .font(.system(size: 24))
            })
            .frame(width: 200,
                   height: 50,
                   alignment: .center)
            .background(Color.green)
            .cornerRadius(8)
            .alert(isPresented: $showAlert,
                   content: {
                Alert(title: Text("purchase successful"),
                message:Text("Thank you for your purchase"),
                      dismissButton: .default(Text("Got it")))
            })
            
            Spacer()
            
        }
        .navigationTitle("SwiftUI Alerts")
    }
}

#Preview {
    AlertExample()
}
