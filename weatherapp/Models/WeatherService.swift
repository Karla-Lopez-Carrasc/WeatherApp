//
//  WeatherService.swift
//  weatherapp
//
//  Created by Karla Lopez on 21/02/26.
//


import Foundation

final class WeatherService {
    
//  MARK: Singleton
    static let shared = WeatherService()
    
    private init() {}
    
    func fetchWeather(for city: String) async throws -> WeatherResponse {
        
        let apiKey = Config.apiKey
        
        guard let cityEncoded = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
            throw URLError(.badURL)
        }
        
        let urlString = "https://api.weatherapi.com/v1/current.json?key=\(apiKey)&q=\(cityEncoded)&aqi=no"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }
}
