//
//  WeatherResponse.swift
//  weatherapp
//
//  Created by Karla Lopez on 21/02/26.
//


import Foundation

struct WeatherResponse: Codable {
    let location: WeatherLocation
    let current: WeatherCurrent
}

struct WeatherLocation: Codable {
    let name: String
    let region: String
    let country: String
    let lat: Double
    let lon: Double
    let localtime: String
}

struct WeatherCurrent: Codable {
    let temp_c: Double
    let temp_f: Double
    let uv: Double
    let is_day: Int
    let last_updated: String
    let condition: WeatherCondition
}

struct WeatherCondition: Codable {
    let text: String
    let icon: String
}
