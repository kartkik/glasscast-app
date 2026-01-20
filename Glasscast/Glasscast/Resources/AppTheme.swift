//
//  AppTheme.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import SwiftUI

/// App theme configuration for Glasscast
struct AppTheme {
    // MARK: - Liquid Background Gradient
    static var liquidBackground: LinearGradient {
        LinearGradient(
            gradient: Gradient(stops: [
                .init(color: AppColors.backgroundDark, location: 0.0),
                .init(color: AppColors.backgroundMid1, location: 0.25),
                .init(color: AppColors.backgroundMid2, location: 0.5),
                .init(color: AppColors.backgroundMid1, location: 0.75),
                .init(color: AppColors.backgroundDark, location: 1.0)
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    // MARK: - Primary Gradient
    static var primaryGradient: LinearGradient {
        LinearGradient(
            gradient: Gradient(colors: [
                AppColors.primaryLight,
                AppColors.primary
            ]),
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}

// MARK: - View Extensions for Theme
extension View {
    /// Apply the liquid background gradient
    func liquidBackground() -> some View {
        ZStack {
            AppTheme.liquidBackground
                .ignoresSafeArea()
            
            // Radial glow overlay
            RadialGradient(
                gradient: Gradient(colors: [
                    AppColors.primary.opacity(0.15),
                    Color.clear
                ]),
                center: .center,
                startRadius: 0,
                endRadius: 500
            )
            .ignoresSafeArea()
            
            self
        }
    }
    
    /// Apply glass shadow
    func glassShadow() -> some View {
        self.shadow(
            color: AppColors.glassShadow,
            radius: Constants.Glass.shadowRadius,
            x: 0,
            y: 8
        )
    }
    
    /// Apply glow effect (for buttons)
    func glowEffect(color: Color = AppColors.primary, radius: CGFloat = 20) -> some View {
        self.shadow(
            color: color.opacity(0.4),
            radius: radius,
            x: 0,
            y: 0
        )
    }
}
