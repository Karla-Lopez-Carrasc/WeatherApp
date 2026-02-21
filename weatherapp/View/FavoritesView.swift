//
//  FavoritesView.swift
//  weatherapp
//
//  Created by Karla Lopez on 21/02/26.
//


import SwiftUI

struct FavoritesView: View {
    
    @EnvironmentObject var locationViewModel: LocationViewModel
    @ObservedObject private var favoritesManager = FavoritesManager.shared
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var favoriteLocations: [Location] {
        locationViewModel.locations.filter {
            favoritesManager.favorites.contains($0.nombre)
        }
    }
    
    var body: some View {
        
        NavigationStack {
            
            ScrollView {
                
                LazyVGrid(columns: columns, spacing: 20) {
                    
                    ForEach(favoriteLocations) { location in
                        
                        NavigationLink(destination: WeatherDetailView(location: location)) {
                            
                            Image(location.nombre)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 80)
                                .padding()
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(12)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Favoritos")
        }
    }
}


#Preview {
    FavoritesView()
}
