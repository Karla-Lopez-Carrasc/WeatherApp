//
//  FavoritesManager.swift
//  weatherapp
//
//  Created by Karla Lopez on 21/02/26.
//


import Foundation

final class FavoritesManager: ObservableObject {
    
    static let shared = FavoritesManager()
    
    @Published private(set) var favorites: [String] = []
    
    private let key = "favorite_locations"
    
    private init() {
        loadFavorites()
    }
    
    func toggleFavorite(_ location: String) {
        if favorites.contains(location) {
            favorites.removeAll { $0 == location }
        } else {
            favorites.append(location)
        }
        saveFavorites()
    }
    
    func isFavorite(_ location: String) -> Bool {
        favorites.contains(location)
    }
    
    private func saveFavorites() {
        UserDefaults.standard.set(favorites, forKey: key)
    }
    
    private func loadFavorites() {
        favorites = UserDefaults.standard.stringArray(forKey: key) ?? []
    }
}