//
//  DashboardViewModel.swift
//  Glasscast
//
//  Created by LoreMine on 20/01/26.
//

import SwiftUI
import Combine

@MainActor
class DashboardViewModel: ObservableObject {
    @Published var weather: CurrentWeather?
    @Published var forecast: [ForecastItem] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let weatherManager = WeatherManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Bind weather data from WeatherManager
        weatherManager.$currentCityWeather
            .assign(to: \.weather, on: self)
            .store(in: &cancellables)
        
        weatherManager.$forecast
            .assign(to: \.forecast, on: self)
            .store(in: &cancellables)
        
        weatherManager.$isLoading
            .assign(to: \.isLoading, on: self)
            .store(in: &cancellables)
            
        weatherManager.$error
            .assign(to: \.errorMessage, on: self)
            .store(in: &cancellables)
    }
    
    func refreshWeather() async {
        // Use current location or default city
        await weatherManager.fetchWeather(for: "San Francisco")
    }
}
