//
//  CitiesScreen.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import SwiftUI

struct CitiesScreen: View {
    @StateObject private var viewModel = CitiesViewModel()
    
    var body: some View {
        ZStack {
            // Liquid background with blobs
            Color.clear
                .liquidBackground()
            
            VStack(spacing: 0) {
                // Status bar spacer
                Spacer()
                    .frame(height: 20)
                
                // Top Navigation
                HStack {
                    Text("Weather")
                        .font(.system(size: Constants.FontSize.title - 8, weight: .bold))
                        .foregroundColor(AppColors.textPrimary)
                        .tracking(-0.5)
                    
                    Spacer()
                    
                    Button(action: {}) {
                        Image(systemName: "ellipsis")
                            .font(.system(size: Constants.FontSize.md))
                            .foregroundColor(AppColors.textPrimary)
                            .frame(width: 40, height: 40)
                            .glassEffect(cornerRadius: 20, hasBorder: true, hasShadow: false)
                    }
                }
                .padding(.horizontal, Constants.Spacing.lg)
                .padding(.vertical, Constants.Spacing.md)
                
                // Search Bar
                VStack(spacing: 0) {
                    HStack(spacing: Constants.Spacing.md) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: Constants.FontSize.md))
                            .foregroundColor(Color(hex: "#92b7c9"))
                        
                        TextField("Search for a city or airport", text: $viewModel.searchText)
                            .font(.system(size: Constants.FontSize.md))
                            .foregroundColor(AppColors.textPrimary)
                            .textInputAutocapitalization(.words)
                            .onChange(of: viewModel.searchText) { newValue in
                                Task {
                                    await viewModel.searchCities()
                                }
                            }
                        
                        if !viewModel.searchText.isEmpty {
                            Button(action: { viewModel.searchText = "" }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(AppColors.textSecondary)
                            }
                        }
                    }
                    .padding(.horizontal, Constants.Spacing.md)
                    .frame(height: 48)
                    .glassEffect(cornerRadius: Constants.CornerRadius.button, hasBorder: true, hasShadow: false)
                }
                .padding(.horizontal, Constants.Spacing.lg)
                .padding(.vertical, Constants.Spacing.sm)
                .zIndex(10)
                
                // Search Results Overlay
                if !viewModel.searchText.isEmpty && !viewModel.searchResults.isEmpty {
                    VStack(spacing: 0) {
                        ScrollView {
                            VStack(alignment: .leading, spacing: 0) {
                                ForEach(viewModel.searchResults) { city in
                                    Button(action: {
                                        Task {
                                            await viewModel.addFavorite(city: city)
                                        }
                                    }) {
                                        HStack {
                                            VStack(alignment: .leading, spacing: 2) {
                                                Text(city.name)
                                                    .font(.system(size: 16, weight: .semibold))
                                                    .foregroundColor(AppColors.textPrimary)
                                                Text("\(city.country)\(city.state != nil ? ", \(city.state!)" : "")")
                                                    .font(.system(size: 12))
                                                    .foregroundColor(AppColors.textTertiary)
                                            }
                                            Spacer()
                                            Image(systemName: "plus.circle")
                                                .foregroundColor(AppColors.primary)
                                        }
                                        .padding()
                                        .background(Color.white.opacity(0.001))
                                    }
                                    
                                    if city.id != viewModel.searchResults.last?.id {
                                        Divider()
                                            .background(AppColors.divider.opacity(0.3))
                                            .padding(.horizontal)
                                    }
                                }
                            }
                        }
                        .frame(maxHeight: 300)
                        .glassEffect(cornerRadius: Constants.CornerRadius.button, hasBorder: true)
                    }
                    .padding(.horizontal, Constants.Spacing.lg)
                    .transition(.opacity)
                    .zIndex(20)
                }
                
                // Saved Locations Header
                HStack(spacing: 8) {
                    Image(systemName: "pin.fill")
                        .font(.system(size: Constants.FontSize.sm))
                        .foregroundColor(AppColors.primary)
                    
                    Text("Saved Locations")
                        .font(.system(size: Constants.FontSize.lg, weight: .semibold))
                        .foregroundColor(AppColors.textPrimary)
                        .tracking(0.3)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, Constants.Spacing.lg)
                .padding(.top, Constants.Spacing.xl)
                .padding(.bottom, Constants.Spacing.md)
                
                // City Cards Scrollable Area
                ScrollView(showsIndicators: false) {
                    VStack(spacing: Constants.Spacing.md) {
                        if viewModel.isLoadingFavorites {
                            ProgressView()
                                .tint(.white)
                                .padding()
                        } else {
                            ForEach(viewModel.favoriteCities) { favorite in
                                CityCardView(cityName: favorite.city_name, isFavorite: true)
                                    .contextMenu {
                                        Button(role: .destructive) {
                                            Task {
                                                if let id = favorite.id {
                                                    await viewModel.removeFavorite(id: id)
                                                }
                                            }
                                        } label: {
                                            Label("Remove", systemImage: "trash")
                                        }
                                    }
                            }
                            
                            // Section divider
                            HStack(spacing: 8) {
                                Image(systemName: "globe")
                                    .font(.system(size: Constants.FontSize.sm))
                                    .foregroundColor(AppColors.textTertiary)
                                
                                Text("Popular Cities")
                                    .font(.system(size: Constants.FontSize.md, weight: .semibold))
                                    .foregroundColor(AppColors.textSecondary)
                                    .tracking(0.3)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.top, Constants.Spacing.md)
                            
                            // Show popular cities
                            ForEach(viewModel.popularCities.prefix(viewModel.favoriteCities.isEmpty ? 8 : 4), id: \.self) { city in
                                CityCardView(cityName: city, isFavorite: false)
                            }
                        }
                        
                        // Map Preview Card
                        GlassEffectContainer(
                            cornerRadius: Constants.CornerRadius.button,
                            padding: 0,
                            hasBorder: true,
                            hasShadow: false
                        ) {
                            ZStack(alignment: .bottomLeading) {
                                // Map placeholder background
                                Rectangle()
                                    .fill(AppColors.glassTint)
                                    .overlay(
                                        Image(systemName: "map.fill")
                                            .font(.system(size: 60))
                                            .foregroundColor(.white.opacity(0.05))
                                    )
                                
                                // Gradient overlay
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color.clear,
                                        AppColors.backgroundDark.opacity(0.8)
                                    ]),
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                                
                                // Text content
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("WEATHER RADAR")
                                        .font(.system(size: Constants.FontSize.xs, weight: .bold))
                                        .foregroundColor(AppColors.primary)
                                        .tracking(2)
                                    
                                    Text("View detailed maps")
                                        .font(.system(size: Constants.FontSize.sm, weight: .medium))
                                        .foregroundColor(AppColors.textPrimary)
                                }
                                .padding(Constants.Spacing.md)
                            }
                            .frame(height: 160)
                        }
                        .padding(.top, Constants.Spacing.lg)
                    }
                    .padding(.horizontal, Constants.Spacing.lg)
                    .padding(.bottom, Constants.Spacing.xl)
                }
            }
            .task {
                await viewModel.loadFavorites()
            }
        }
    }
}


// MARK: - City Card View Wrapper
struct CityCardView: View {
    @StateObject private var weatherManager = WeatherManager.shared
    @State private var weather: CurrentWeather?
    @State private var isLoading = true
    let cityName: String
    let isFavorite: Bool
    
    var body: some View {
        Group {
            if isLoading {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(cityName)
                            .font(.system(size: Constants.FontSize.xl, weight: .bold))
                            .foregroundColor(AppColors.textPrimary)
                        Text("Loading...")
                            .font(.system(size: Constants.FontSize.sm))
                            .foregroundColor(AppColors.textSecondary)
                    }
                    Spacer()
                    ProgressView().tint(.white)
                }
                .padding(20)
                .glassEffect(cornerRadius: Constants.CornerRadius.button, hasBorder: true, hasShadow: false)
            } else if let weather = weather {
                CityCard(
                    time: {
                        let formatter = DateFormatter()
                        formatter.dateFormat = "h:mm a"
                        return formatter.string(from: Date())
                    }(),
                    city: weather.name,
                    condition: weather.weather.first?.main ?? "Clear",
                    temperature: "\(weather.main.tempCelsius)°",
                    high: "\(weather.main.maxCelsius)°",
                    low: "\(weather.main.minCelsius)°",
                    isFavorite: isFavorite
                )
            } else {
                // Error state
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(cityName)
                            .font(.system(size: Constants.FontSize.xl, weight: .bold))
                            .foregroundColor(AppColors.textPrimary)
                        Text("Unable to load weather")
                            .font(.system(size: Constants.FontSize.sm))
                            .foregroundColor(AppColors.textTertiary)
                    }
                    Spacer()
                    Image(systemName: "exclamationmark.triangle")
                        .foregroundColor(AppColors.textTertiary)
                }
                .padding(20)
                .glassEffect(cornerRadius: Constants.CornerRadius.button, hasBorder: true, hasShadow: false)
            }
        }
        .task {
            // Internal weather fetch for the card
            let urlString = "\(WeatherConfig.baseURL)/weather?q=\(cityName)&appid=\(WeatherConfig.apiKey)"
            if let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "") {
                do {
                    let (data, _) = try await URLSession.shared.data(from: url)
                    let response = try JSONDecoder().decode(CurrentWeather.self, from: data)
                    self.weather = response
                } catch {
                    print("Error fetching city card weather: \(error)")
                    self.weather = nil
                }
                isLoading = false
            }
        }
    }
}


// MARK: - City Card
struct CityCard: View {
    let time: String
    let city: String
    let condition: String
    let temperature: String
    let high: String
    let low: String
    let isFavorite: Bool
    
    var body: some View {
        Button(action: {}) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        Text(time)
                            .font(.system(size: Constants.FontSize.sm, weight: .medium))
                            .foregroundColor(Color(hex: "#92b7c9"))
                        
                        if isFavorite {
                            Image(systemName: "pin.fill")
                                .font(.system(size: 10))
                                .foregroundColor(AppColors.primary)
                        }
                    }
                    
                    Text(city)
                        .font(.system(size: Constants.FontSize.xl, weight: .bold))
                        .foregroundColor(AppColors.textPrimary)
                    
                    Text(condition)
                        .font(.system(size: Constants.FontSize.sm))
                        .foregroundColor(Color(hex: "#92b7c9"))
                        .padding(.top, 2)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 8) {
                    Text(temperature)
                        .font(.system(size: 36, weight: .light))
                        .foregroundColor(AppColors.textPrimary)
                        .tracking(-1)
                    
                    if #available(iOS 16.0, *) {
                        Text("H:\(high) L:\(low)")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(isFavorite ? AppColors.primary : AppColors.textPrimary.opacity(0.8))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(
                                isFavorite ? AppColors.primary.opacity(0.2) : Color.white.opacity(0.1)
                            )
                            .cornerRadius(12)
                            .tracking(1.5)
                    } else {
                        // Fallback on earlier versions
                    }
                }
            }
            .padding(20)
            .glassEffect(cornerRadius: Constants.CornerRadius.button, hasBorder: true, hasShadow: false)
        }
    }
}

// MARK: - Preview
#Preview {
    CitiesScreen()
}
