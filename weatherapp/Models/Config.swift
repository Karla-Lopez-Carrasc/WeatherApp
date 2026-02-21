//
//  Config.swift
//  weatherapp
//
//  Created by Karla Lopez on 21/02/26.
//


import Foundation

struct Config {
    static var apiKey: String {
        guard let key = Bundle.main.object(forInfoDictionaryKey: "WeatherAPIKey") as? String else {
            fatalError("API Key no encontrada en Info.plist")
        }
        return key
    }
}