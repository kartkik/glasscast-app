//
//  CitiesViewModel.swift
//  Glasscast
//
//  Created by LoreMine on 20/01/26.
//

import SwiftUI
import Combine

@MainActor
class CitiesViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var favoriteCities: [FavoriteCity] = []
    @Published var searchResults: [City] = []
    @Published var isLoadingFavorites = false
    
    // Popular cities to show when no favorites or searched
    let popularCities = [
        "New York", "London", "Tokyo", "Paris", 
        "Dubai", "Singapore", "Sydney", "Mumbai"
    ]
    
    private let weatherManager = WeatherManager.shared
    private let supabaseManager = SupabaseManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Bind search results from WeatherManager
        weatherManager.$searchResults
            .assign(to: \.searchResults, on: self)
            .store(in: &cancellables)
    }
    
    func searchCities() async {
        await weatherManager.searchCities(query: searchText)
    }
    
    func loadFavorites() async {
        isLoadingFavorites = true
        do {
            favoriteCities = try await supabaseManager.fetchFavoriteCities()
        } catch {
            print("Error loading favorites: \(error)")
        }
        isLoadingFavorites = false
    }
    
    func addFavorite(city: City) async {
        do {
            try await supabaseManager.addFavoriteCity(
                name: city.name,
                lat: city.lat,
                lon: city.lon
            )
            await loadFavorites()
            searchText = ""
        } catch {
            print("Error adding favorite: \(error)")
        }
    }
    
    func removeFavorite(id: UUID) async {
        do {
            try await supabaseManager.removeFavoriteCity(id: id)
            await loadFavorites()
        } catch {
            print("Error removing favorite: \(error)")
        }
    }
}
