//
//  Constants.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import SwiftUI

/// App-wide constants for Glasscast
struct Constants {
    // MARK: - Spacing
    struct Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }
    
    // MARK: - Corner Radius
    struct CornerRadius {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 20
        static let xxl: CGFloat = 24
        static let xxxl: CGFloat = 32
        static let logo: CGFloat = 24
        static let card: CGFloat = 32
        static let button: CGFloat = 12
        static let input: CGFloat = 12
        static let social: CGFloat = 999 // Full circle
    }
    
    // MARK: - Glass Effect
    struct Glass {
        static let blur: CGFloat = 24
        static let opacity: CGFloat = 0.05
        static let borderWidth: CGFloat = 1
        static let shadowRadius: CGFloat = 32
        static let shadowOpacity: CGFloat = 0.37
    }
    
    // MARK: - Animation
    struct Animation {
        static let quick: SwiftUI.Animation = .easeInOut(duration: 0.2)
        static let normal: SwiftUI.Animation = .easeInOut(duration: 0.3)
        static let slow: SwiftUI.Animation = .easeInOut(duration: 0.5)
    }
    
    // MARK: - Sizes
    struct Size {
        static let logo: CGFloat = 80
        static let logoIcon: CGFloat = 48
        static let inputHeight: CGFloat = 56
        static let buttonHeight: CGFloat = 56
        static let socialButton: CGFloat = 56
        static let iconSize: CGFloat = 24
        static let cardMaxWidth: CGFloat = 420
    }
    
    // MARK: - Font Sizes
    struct FontSize {
        static let xs: CGFloat = 12
        static let sm: CGFloat = 14
        static let md: CGFloat = 16
        static let lg: CGFloat = 18
        static let xl: CGFloat = 24
        static let title: CGFloat = 42
    }
}
