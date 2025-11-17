//
//  NavigationViewExample.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct NavigationViewExample: View {
    var body: some View {
        NavigationStack {
                    VStack {
                        NavigationLink("Go to Detail Page") {
                            DetailView()
                        }
                        .padding()
                    }
                    .navigationTitle("Home")
                }
    }
}

struct DetailView: View {
    var body: some View {
        Text("This is detail view")
            .navigationTitle("Details")
    }
}

#Preview {
    NavigationViewExample()
}
