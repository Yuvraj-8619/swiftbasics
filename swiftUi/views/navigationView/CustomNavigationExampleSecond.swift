//
//  NavigationExampleSecond.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct CustomNavigationExampleSecond: View {
    var body: some View {
        NavigationStack {
            Text("Home")
                .navigationTitle("Dashboard")
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button(action: {}) {
                            Image(systemName: "line.3.horizontal")
                                .font(.title2)
                        }
                    }
                    
                    ToolbarItem(placement: .navigationBarTrailing) {
                        HStack {
                            Button(action: {}) {
                                Image(systemName: "bell")
                            }
                            Button(action: {}) {
                                Image(systemName: "gear")
                            }
                        }
                    }
                }
        }

    }
}

#Preview {
    CustomNavigationExampleSecond()
}
