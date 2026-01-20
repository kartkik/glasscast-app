//
//  WeatherManager.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import Foundation
import SwiftUI
import Combine

// MARK: - Models

struct CurrentWeather: Codable {
    let name: String
    let main: MainWeather
    let weather: [WeatherDescription]
    let wind: Wind
}

struct MainWeather: Codable {
    let temp: Double
    let humidity: Int
    let temp_min: Double
    let temp_max: Double
    
    var tempCelsius: Int { Int(temp - 273.15) }
    var minCelsius: Int { Int(temp_min - 273.15) }
    var maxCelsius: Int { Int(temp_max - 273.15) }
}

struct WeatherDescription: Codable {
    let main: String
    let description: String
    let icon: String
}

struct Wind: Codable {
    let speed: Double
}

struct ForecastResponse: Codable {
    let list: [ForecastItem]
}

struct ForecastItem: Codable {
    let dt: TimeInterval
    let main: MainWeather
    let weather: [WeatherDescription]
}

struct City: Codable, Identifiable {
    let id = UUID()
    let name: String
    let lat: Double
    let lon: Double
    let country: String
    let state: String?
    
    enum CodingKeys: String, CodingKey {
        case name, lat, lon, country, state
    }
}

// MARK: - Weather Manager

@MainActor
class WeatherManager: ObservableObject {
    static let shared = WeatherManager()
    
    @Published var currentCityWeather: CurrentWeather?
    @Published var forecast: [ForecastItem] = []
    @Published var searchResults: [City] = []
    @Published var isLoading = false
    @Published var error: String?
    
    private init() {}
    
    func fetchWeather(for cityName: String) async {
        isLoading = true
        error = nil
        
        let urlString = "\(WeatherConfig.baseURL)/weather?q=\(cityName)&appid=\(WeatherConfig.apiKey)"
        guard let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "") else {
            error = "Invalid City Name"
            isLoading = false
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(CurrentWeather.self, from: data)
            self.currentCityWeather = response
            await fetchForecast(for: cityName)
        } catch {
            self.error = "Could not fetch weather: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    func fetchForecast(for cityName: String) async {
        let urlString = "\(WeatherConfig.baseURL)/forecast?q=\(cityName)&appid=\(WeatherConfig.apiKey)"
        guard let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "") else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(ForecastResponse.self, from: data)
            
            // Filter to get one forecast per day (OpenWeather provides every 3 hours)
            let filtered = response.list.filter { item in
                let date = Date(timeIntervalSince1970: item.dt)
                return Calendar.current.component(.hour, from: date) == 12
            }
            self.forecast = filtered
        } catch {
            print("Forecast error: \(error)")
        }
    }
    
    func searchCities(query: String) async {
        guard !query.isEmpty else {
            self.searchResults = []
            return
        }
        
        let urlString = "\(WeatherConfig.geoURL)/direct?q=\(query)&limit=10&appid=\(WeatherConfig.apiKey)"
        guard let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "") else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let results = try JSONDecoder().decode([City].self, from: data)
            self.searchResults = results
        } catch {
            print("Search error: \(error)")
        }
    }
    
    // Helper to map weather main to SF Symbols
    func systemIcon(for condition: String) -> String {
        switch condition.lowercased() {
        case "clear": return "sun.max.fill"
        case "clouds": return "cloud.sun.fill"
        case "rain", "drizzle": return "cloud.rain.fill"
        case "thunderstorm": return "cloud.bolt.rain.fill"
        case "snow": return "cloud.snow.fill"
        case "mist", "smoke", "haze", "dust", "fog": return "cloud.fog.fill"
        default: return "cloud.fill"
        }
    }
}
