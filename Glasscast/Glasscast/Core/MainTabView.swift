//
//  MainTabView.swift
//  Glasscast
//
//  Created by LoreMine on 20/01/26.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            CitiesScreen()
                .tabItem {
                    Label("Cities", systemImage: "location.fill")
                }
                .tag(0)
            
            ExploreView()
                .tabItem {
                    Label("Explore", systemImage: "safari")
                }
                .tag(1)
            
            SettingsScreen()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(2)
        }
    }
}

// MARK: - Explore View Placeholder
struct ExploreView: View {
    var body: some View {
        ZStack {
            // Liquid background
            Color.clear
                .liquidBackground()
            
            VStack(spacing: 20) {
                Image(systemName: "safari")
                    .font(.system(size: 60))
                    .foregroundColor(AppColors.primary)
                
                Text("Explore")
                    .font(.system(size: Constants.FontSize.title, weight: .bold))
                    .foregroundColor(AppColors.textPrimary)
                
                Text("Discover weather around the world")
                    .font(.system(size: Constants.FontSize.md))
                    .foregroundColor(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
    }
}

#Preview {
    MainTabView()
}
