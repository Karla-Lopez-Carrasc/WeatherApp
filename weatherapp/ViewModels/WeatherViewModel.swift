//
//  WeatherViewModel.swift
//  weatherapp
//
//  Created by Karla Lopez on 21/02/26.
//

import Foundation

@MainActor
class WeatherViewModel: ObservableObject {
    
    @Published var weather: WeatherResponse?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    func fetchWeather(for city: String) async {
        
        isLoading = true
        errorMessage = nil
        
        do {
            weather = try await WeatherService.shared.fetchWeather(for: city)
        } catch {
            errorMessage = "No se pudo obtener el clima. Verifica tu conexión."
        }
        
        isLoading = false
    }
}
