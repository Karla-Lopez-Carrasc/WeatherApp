//
//  MainTabView.swift
//  weatherapp
//
//  Created by Karla Lopez on 21/02/26.
//

import SwiftUI

struct MainTabView: View {
    
    @StateObject private var locationViewModel = LocationViewModel()
    
    var body: some View {
        
        TabView {
            
            LocationListView()
                .environmentObject(locationViewModel)
                .tabItem {
                    Label("Ubicación", systemImage: "location")
                }
            
            FavoritesView()
                .environmentObject(locationViewModel)
                .tabItem {
                    Label("Favoritos", systemImage: "star")
                }
        }
    }
}


#Preview {
    FavoritesView()
}
