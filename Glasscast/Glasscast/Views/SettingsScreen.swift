//
//  SettingsScreen.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import SwiftUI

struct SettingsScreen: View {
    @State private var temperatureUnit: TemperatureUnit = .celsius
    @State private var dailySummaryEnabled = true
    @State private var severeAlertsEnabled = false
    @State private var selectedTab: Tab = .settings
    
    var body: some View {
        ZStack {
            // Background gradient
            RadialGradient(
                gradient: Gradient(colors: [
                    Color(hex: "#1a2a33"),
                    AppColors.backgroundDark
                ]),
                center: .topLeading,
                startRadius: 0,
                endRadius: 800
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Top App Bar
                HStack {
                    Button(action: {}) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(AppColors.textPrimary)
                            .frame(width: 40, height: 40)
                            .glassEffect(cornerRadius: 20, hasBorder: true, hasShadow: false)
                    }
                    
                    Spacer()
                    
                    Text("Settings")
                        .font(.system(size: Constants.FontSize.lg, weight: .semibold))
                        .foregroundColor(AppColors.textPrimary)
                        .tracking(-0.3)
                    
                    Spacer()
                    
                    // Invisible spacer to center title
                    Color.clear.frame(width: 40, height: 40)
                }
                .padding(.horizontal, Constants.Spacing.md)
                .padding(.top, Constants.Spacing.lg)
                .padding(.bottom, Constants.Spacing.sm)
                .background(.ultraThinMaterial.opacity(0.5))
                
                // Main Content
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: Constants.Spacing.xl) {
                        // Temperature Unit Section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("TEMPERATURE UNIT")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(AppColors.textQuaternary)
                                .tracking(1.5)
                                .padding(.horizontal, 4)
                            
                            // Segmented Control for Temperature
                            HStack(spacing: 0) {
                                TemperatureButton(
                                    title: "Celsius",
                                    isSelected: temperatureUnit == .celsius,
                                    action: { temperatureUnit = .celsius }
                                )
                                
                                TemperatureButton(
                                    title: "Fahrenheit",
                                    isSelected: temperatureUnit == .fahrenheit,
                                    action: { temperatureUnit = .fahrenheit }
                                )
                            }
                            .padding(4)
                            .frame(height: 48)
                            .glassEffect(cornerRadius: Constants.CornerRadius.button, hasBorder: true, hasShadow: false)
                        }
                        .padding(.top, Constants.Spacing.lg)
                        
                        // Notifications Section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("NOTIFICATIONS")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(AppColors.textQuaternary)
                                .tracking(1.5)
                                .padding(.horizontal, 4)
                            
                            VStack(spacing: 12) {
                                ToggleSettingRow(
                                    title: "Daily Summary",
                                    subtitle: "Morning weather outlook",
                                    isOn: $dailySummaryEnabled
                                )
                                
                                ToggleSettingRow(
                                    title: "Severe Alerts",
                                    subtitle: "Real-time storm warnings",
                                    isOn: $severeAlertsEnabled
                                )
                            }
                        }
                        
                        // Information Section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("INFORMATION")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(AppColors.textQuaternary)
                                .tracking(1.5)
                                .padding(.horizontal, 4)
                            
                            VStack(spacing: 0) {
                                NavigationRow(title: "About Glasscast", showDivider: true)
                                NavigationRow(title: "Privacy Policy", showDivider: true)
                                NavigationRow(title: "Terms of Service", showDivider: false)
                            }
                            .glassEffect(cornerRadius: Constants.CornerRadius.button, hasBorder: true, hasShadow: false)
                            
                            Text("Glasscast Version 2.4.1 (Build 492)")
                                .font(.system(size: 12))
                                .foregroundColor(AppColors.textPrimary.opacity(0.2))
                                .frame(maxWidth: .infinity)
                                .padding(.top, Constants.Spacing.md)
                        }
                        
                        // Sign Out Button
                        Button(action: {
                            Task {
                                await SupabaseManager.shared.signOut()
                            }
                        }) {
                            Text("Sign Out")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color(hex: "#ef4444").opacity(0.9))
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(
                                    RoundedRectangle(cornerRadius: Constants.CornerRadius.button)
                                        .fill(Color(hex: "#ef4444").opacity(0.08))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: Constants.CornerRadius.button)
                                                .strokeBorder(Color(hex: "#ef4444").opacity(0.15), lineWidth: 1)
                                        )
                                        .background(
                                            RoundedRectangle(cornerRadius: Constants.CornerRadius.button)
                                                .fill(.ultraThinMaterial)
                                                .opacity(0.8)
                                        )
                                )
                        }
//                        .buttonStyle(ScaleButtonStyle())
                        .padding(.top, Constants.Spacing.md)
                    }
                    .padding(.horizontal, Constants.Spacing.md)
                    .padding(.bottom, 140) // Space for tab bar
                }
            }
            
   
        }
    }
}

// MARK: - Temperature Unit Enum
enum TemperatureUnit {
    case celsius
    case fahrenheit
}

// MARK: - Temperature Button
struct TemperatureButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: Constants.FontSize.sm, weight: .medium))
                .foregroundColor(isSelected ? AppColors.primary : AppColors.textTertiary)
                .frame(maxWidth: .infinity)
                .frame(height: 40)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(isSelected ? AppColors.primary.opacity(0.2) : Color.clear)
                )
                .animation(Constants.Animation.normal, value: isSelected)
        }
    }
}

// MARK: - Toggle Setting Row
struct ToggleSettingRow: View {
    let title: String
    let subtitle: String
    @Binding var isOn: Bool
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(AppColors.textPrimary)
                
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(AppColors.textQuaternary)
            }
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .toggleStyle(CustomToggleStyle())
        }
        .padding(20)
        .glassEffect(cornerRadius: Constants.CornerRadius.button, hasBorder: true, hasShadow: false)
    }
}

// MARK: - Custom Toggle Style
struct CustomToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            RoundedRectangle(cornerRadius: 14)
                .fill(configuration.isOn ? AppColors.primary : Color.white.opacity(0.1))
                .frame(width: 48, height: 28)
                .overlay(
                    Circle()
                        .fill(.white)
                        .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 1)
                        .padding(2)
                        .offset(x: configuration.isOn ? 10 : -10)
                )
                .onTapGesture {
                    withAnimation(Constants.Animation.normal) {
                        configuration.isOn.toggle()
                    }
                }
        }
    }
}

// MARK: - Navigation Row
struct NavigationRow: View {
    let title: String
    let showDivider: Bool
    
    var body: some View {
        Button(action: {}) {
            HStack {
                Text(title)
                    .font(.system(size: 15))
                    .foregroundColor(AppColors.textPrimary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(AppColors.textPrimary.opacity(0.3))
            }
            .padding(Constants.Spacing.md)
            .background(Color.white.opacity(0.00001)) // Tap target
            .if(showDivider) { view in
                view.overlay(
                    Rectangle()
                        .fill(AppColors.divider.opacity(0.5))
                        .frame(height: 1),
                    alignment: .bottom
                )
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Tab Enum
enum Tab: Hashable {
    case cities
    case explore
    case map
    case settings
}

// MARK: - Bottom Nav Bar


// MARK: - Bottom Nav Button
struct BottomNavButton: View {
    let icon: String
    let isSelected: Bool
    var hasIndicator: Bool = false
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 26))
                    .foregroundColor(isSelected ? AppColors.primary : AppColors.textPrimary.opacity(0.4))
                
                if hasIndicator && isSelected {
                    Circle()
                        .fill(AppColors.primary)
                        .frame(width: 4, height: 4)
                } else {
                    Color.clear.frame(height: 4)
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Preview
#Preview {
    SettingsScreen()
}
