//
//  WeatherConfig.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import Foundation

/// OpenWeather mapping and configuration.
struct WeatherConfig {
    static let apiKey: String = {
        try! AppConfig.value(for: "WEATHER_API_KEY")
    }()
    static let baseURL = "https://api.openweathermap.org/data/2.5"
    static let geoURL = "https://api.openweathermap.org/geo/1.0"
}
