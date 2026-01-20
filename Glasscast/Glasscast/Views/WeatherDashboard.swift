//
//  WeatherDashboard.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import SwiftUI

struct WeatherDashboard: View {
    @StateObject private var viewModel = DashboardViewModel()
    
    var body: some View {
        ZStack {
            // Liquid background with radial gradients
            Color.clear
                .liquidBackground()
            
            if viewModel.isLoading && viewModel.weather == nil {
                ProgressView()
                    .tint(.white)
            } else if let error = viewModel.errorMessage {
                VStack {
                    Text("Error")
                        .font(.headline)
                    Text(error)
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                    Button("Retry") {
                        Task {
                            await viewModel.refreshWeather()
                        }
                    }
                    .padding()
                    .glassEffect(hasBorder: true)
                }
                .foregroundColor(.white)
            } else {
                VStack(spacing: 0) {
                    // Top App Bar
                    HStack {
                        HStack(spacing: 8) {
                            Image(systemName: "location.fill")
                                .font(.system(size: 16))
                                .foregroundColor(AppColors.textPrimary.opacity(0.8))
                            
                            Text(viewModel.weather?.name ?? "San Francisco")
                                .font(.system(size: Constants.FontSize.lg, weight: .semibold))
                                .foregroundColor(AppColors.textPrimary)
                                .tracking(-0.3)
                        }
                        
                        Spacer()
                        
                        Button(action: {}) {
                            Image(systemName: "person.circle.fill")
                                .font(.system(size: Constants.Size.iconSize))
                                .foregroundColor(AppColors.textPrimary)
                                .frame(width: 40, height: 40)
                                .glassEffect(cornerRadius: 20, hasBorder: true, hasShadow: false)
                        }
                    }
                    .padding(.horizontal, Constants.Spacing.lg)
                    .padding(.top, Constants.Spacing.lg)
                    .padding(.bottom, Constants.Spacing.sm)
                    
                    // Main Hero Section
                    VStack(spacing: Constants.Spacing.md) {
                        Spacer()
                        
                        // Weather Icon with Glow
                        ZStack {
                            Circle()
                                .fill(AppColors.primary.opacity(0.2))
                                .blur(radius: 60)
                                .frame(width: 200, height: 200)
                            
                            Image(systemName: WeatherManager.shared.systemIcon(for: viewModel.weather?.weather.first?.main ?? ""))
                                .font(.system(size: 120, weight: .ultraLight))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.white, .white.opacity(0.9)],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .shadow(color: AppColors.primary.opacity(0.4), radius: 20)
                        }
                        .padding(.bottom, Constants.Spacing.md)
                        
                        // Main Temperature
                        VStack(spacing: Constants.Spacing.sm) {
                            Text("\(viewModel.weather?.main.tempCelsius ?? 0)°")
                                .font(.system(size: 110, weight: .ultraLight))
                                .foregroundColor(AppColors.textPrimary)
                                .tracking(-4)
                                .shadow(color: AppColors.primary.opacity(0.4), radius: 20)
                            
                            Text(viewModel.weather?.weather.first?.main ?? "Clear")
                                .font(.system(size: Constants.FontSize.xl, weight: .regular))
                                .foregroundColor(AppColors.textPrimary.opacity(0.8))
                                .tracking(0.5)
                            
                            Text("H: \(viewModel.weather?.main.maxCelsius ?? 0)° L: \(viewModel.weather?.main.minCelsius ?? 0)°")
                                .font(.system(size: Constants.FontSize.md, weight: .medium))
                                .foregroundColor(AppColors.textTertiary)
                        }
                        
                        // Stats Strip
                        HStack(spacing: Constants.Spacing.md) {
                            WeatherStatCard(icon: "humidity.fill", label: "Humidity", value: "\(viewModel.weather?.main.humidity ?? 0)%")
                            WeatherStatCard(icon: "wind", label: "Wind", value: "\(Int(viewModel.weather?.wind.speed ?? 0)) km/h")
                            WeatherStatCard(icon: "sun.max.fill", label: "UV Index", value: "4") // Static as OWM needs separate API for UV
                        }
                        .padding(.horizontal, Constants.Spacing.lg)
                        .padding(.top, Constants.Spacing.xxl)
                        
                        Spacer()
                    }
                    
                    // Forecast Section
                    VStack(alignment: .leading, spacing: Constants.Spacing.md) {
                        HStack {
                            Text("5-DAY FORECAST")
                                .font(.system(size: Constants.FontSize.xs, weight: .semibold))
                                .foregroundColor(AppColors.textTertiary)
                                .tracking(2)
                            
                            Spacer()
                            
                            Image(systemName: "calendar")
                                .font(.system(size: Constants.FontSize.sm))
                                .foregroundColor(AppColors.primary)
                        }
                        .padding(.horizontal, Constants.Spacing.lg)
                        
                        // Horizontal Scroll Forecast Cards
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: Constants.Spacing.md) {
                                ForEach(Array(viewModel.forecast.prefix(5).enumerated()), id: \.offset) { index, item in
                                    ForecastCard(
                                            day: index == 0 ? "Today" : {
                                                let date = Date(timeIntervalSince1970: item.dt)
                                                let formatter = DateFormatter()
                                                formatter.dateFormat = "EEE"
                                                return formatter.string(from: date)
                                            }(),
                                            icon: WeatherManager.shared.systemIcon(for: item.weather.first?.main ?? ""),
                                            highTemp: "\(item.main.tempCelsius)°",
                                            lowTemp: "\(item.main.tempCelsius - 4)°", // Approx low for 3h forecast bit
                                            isToday: index == 0
                                        )
                                    }
                                }
                            }
                            .padding(.horizontal, Constants.Spacing.lg)
                        }
                    }
                    .padding(.bottom, Constants.Spacing.md)
                    
                    // Map/Radar Section
                    VStack {
                        GlassEffectContainer(
                            cornerRadius: Constants.CornerRadius.xl,
                            padding: 0,
                            hasBorder: true,
                            hasShadow: false
                        ) {
                            ZStack {
                                // Map placeholder
                                Rectangle()
                                    .fill(AppColors.glassTint)
                                    .overlay(
                                        Image(systemName: "map.fill")
                                            .font(.system(size: 40))
                                            .foregroundColor(.white.opacity(0.1))
                                    )
                                
                                VStack(spacing: 4) {
                                    Image(systemName: "map")
                                        .font(.system(size: Constants.Size.iconSize))
                                        .foregroundColor(AppColors.textPrimary)
                                    
                                    Text("VIEW RADAR")
                                        .font(.system(size: Constants.FontSize.xs, weight: .semibold))
                                        .foregroundColor(AppColors.textPrimary.opacity(0.8))
                                        .tracking(2)
                                }
                            }
                            .frame(height: 128)
                        }
                    }
                    .padding(.horizontal, Constants.Spacing.lg)
                    .padding(.bottom, Constants.Spacing.xl)
                    .task {
                        await viewModel.refreshWeather()
                    }
                }
            }
        }
    }
    
    // MARK: - Weather Stat Card
    struct WeatherStatCard: View {
        let icon: String
        let label: String
        let value: String
        
        var body: some View {
            GlassEffectContainer(
                cornerRadius: Constants.CornerRadius.button,
                padding: 12,
                hasBorder: true,
                hasShadow: false
            ) {
                VStack(spacing: 4) {
                    Image(systemName: icon)
                        .font(.system(size: Constants.FontSize.sm))
                        .foregroundColor(AppColors.primary)
                    
                    Text(label)
                        .font(.system(size: Constants.FontSize.xs))
                        .foregroundColor(AppColors.textQuaternary)
                    
                    Text(value)
                        .font(.system(size: Constants.FontSize.sm, weight: .semibold))
                        .foregroundColor(AppColors.textPrimary)
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
    
    // MARK: - Forecast Card
    struct ForecastCard: View {
        let day: String
        let icon: String
        let highTemp: String
        let lowTemp: String
        let isToday: Bool
        
        var body: some View {
            VStack(spacing: 12) {
                Text(day.uppercased())
                    .font(.system(size: Constants.FontSize.xs, weight: .semibold))
                    .foregroundColor(isToday ? AppColors.textPrimary : AppColors.textSecondary)
                
                Image(systemName: icon)
                    .font(.system(size: 28))
                    .foregroundColor(isToday ? AppColors.textPrimary : AppColors.primary)
                    .symbolRenderingMode(.hierarchical)
                
                VStack(spacing: 2) {
                    Text(highTemp)
                        .font(.system(size: Constants.FontSize.lg, weight: .bold))
                        .foregroundColor(AppColors.textPrimary)
                    
                    Text(lowTemp)
                        .font(.system(size: 10))
                        .foregroundColor(isToday ? AppColors.textTertiary : AppColors.textQuaternary)
                }
            }
            .frame(minWidth: 85)
            .padding(.vertical, Constants.Spacing.lg)
            .padding(.horizontal, 12)
            .background(
                RoundedRectangle(cornerRadius: Constants.CornerRadius.xl)
                    .fill(isToday ? AppColors.primary.opacity(0.2) : AppColors.glassTint)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Constants.CornerRadius.xl)
                    .strokeBorder(
                        isToday ? AppColors.primary.opacity(0.3) : AppColors.glassBorder,
                        lineWidth: 1
                    )
            )
            .background(
                RoundedRectangle(cornerRadius: Constants.CornerRadius.xl)
                    .fill(.ultraThinMaterial)
                    .opacity(0.8)
            )
        }
    }


// MARK: - Preview
#Preview {
    WeatherDashboard()
}
