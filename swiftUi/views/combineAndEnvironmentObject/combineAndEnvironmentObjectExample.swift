//
//  combineAndEnvironmentObject.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct combineAndEnvironmentObject: View {
    var body: some View {
        
    }
}
enum SortOption: String, CaseIterable {
    case name = "Name"
    case rating = "Rating"
    case price = "Price"
}




/// UserSettings (Combine + UserDefaults)
class UserSettings: ObservableObject {

    @Published var sortOption: SortOption {
        didSet {
            UserDefaults.standard.set(sortOption.rawValue, forKey: "sortOption")
        }
    }
    
    init() {
        let savedValue = UserDefaults.standard.string(forKey: "sortOption") ?? SortOption.name.rawValue
        self.sortOption = SortOption(rawValue: savedValue) ?? .name
    }
}



struct SettingsView: View {
    @EnvironmentObject var settings: UserSettings

    var body: some View {
        Form {
            Picker("Sort Restaurants By", selection: $settings.sortOption) {
                ForEach(SortOption.allCases, id: \.self) { option in
                    Text(option.rawValue).tag(option)
                }
            }
        }
    }
}

struct RestaurantListView: View {
    @EnvironmentObject var settings: UserSettings
    
    let restaurants = [
        ("KFC", 4.0, 200),
        ("Dominos", 3.8, 300),
        ("Subway", 4.5, 250)
    ]
    
    var sortedList: [(String, Double, Int)] {
        switch settings.sortOption {
        case .name:
            return restaurants.sorted { $0.0 < $1.0 }
        case .rating:
            return restaurants.sorted { $0.1 > $1.1 }
        case .price:
            return restaurants.sorted { $0.2 < $1.2 }
        }
    }

    var body: some View {
        List(sortedList, id: \.0) { item in
            Text("\(item.0) — ₹\(item.2)")
        }
    }
}


#Preview {
    combineAndEnvironmentObject()
}
