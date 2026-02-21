//
//  LocationViewModel.swift
//  weatherapp
//
//  Created by Karla Lopez on 21/02/26.
//


import Foundation

class LocationViewModel: ObservableObject {
    
    @Published var locations: [Location] = []
    
    init() {
        loadLocations() //Cargo el JSON local
    }
    
    func loadLocations() {
        guard let url = Bundle.main.url(forResource: "LocationList", withExtension: "json") else {
            print("No se encontró el JSON")
            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            locations = try JSONDecoder().decode([Location].self, from: data)
        } catch {
            print("Error cargando JSON:", error)
        }
    }
}
