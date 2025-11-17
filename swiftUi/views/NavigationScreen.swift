//
//  NavigationView.swift
//  swiftUi
//
//  Created by Deorwine 27 on 11/11/25.
//

import SwiftUI

struct NavigationScreen: View {
    var body: some View {
        NavigationView {
            VStack {
                Image(systemName: "house")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 200, height: 200,
                           alignment: .center)
                    .padding()
                
                Text("First Screen")
                    .font(.system(size: 30,weight: .light,design: .default))
                    .padding()
                NavigationLink(
                    destination: SecondScreen(),
                    label: {
                        ContinueButton()
                }
        
                   )
                
            }
        }
        .navigationTitle("Home")
    }
}
struct ContinueButton: View {
    var body: some View {
        Text("Continue")
            .frame(width: 200, height: 50,
                   alignment: .center)
            .foregroundColor(.white)
            .background(Color.pink)
            .cornerRadius(10)
    }
}
struct SecondScreen: View {
    var body: some View {
            VStack {
                Image(systemName: "bell")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 200, height: 200,
                           alignment: .center)
                    .padding()
                
                Text("Second Screen")
                    .font(.system(size: 30,weight: .light,design: .default))
                    .padding()
                NavigationLink(
                    destination: Text("Second Screen"),
                    label: {
                        ContinueButton()
                }
        
                   )
                
            }
        
        .navigationTitle("Notificatins")
    }
}
#Preview {
    NavigationScreen()
}
