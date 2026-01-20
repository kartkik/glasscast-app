//
//  GlassEffectModifier.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import SwiftUI

// MARK: - iOS 26 Liquid Glass Effect Modifier
struct LiquidGlassEffect: ViewModifier {
    var cornerRadius: CGFloat = Constants.CornerRadius.card
    var hasBorder: Bool = true
    var hasShadow: Bool = true
    
    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    // Base glass layer
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(AppColors.glassTint)
                    
                    // Frosted glass blur effect
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(.ultraThinMaterial)
                        .opacity(0.8)
                    
                    // Subtle highlight
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    AppColors.glassHighlight,
                                    Color.clear
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    
                    // Border
                    if hasBorder {
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .strokeBorder(AppColors.glassBorder, lineWidth: Constants.Glass.borderWidth)
                    }
                }
                .allowsHitTesting(false) // CRITICAL: Prevent glass background from blocking touches
            )
            .if(hasShadow) { view in
                view.glassShadow()
            }
    }
}

// MARK: - Glass Effect Container
struct GlassEffectContainer<Content: View>: View {
    let content: Content
    var cornerRadius: CGFloat = Constants.CornerRadius.card
    var padding: CGFloat = Constants.Spacing.xl
    var hasBorder: Bool = true
    var hasShadow: Bool = true
    
    init(
        cornerRadius: CGFloat = Constants.CornerRadius.card,
        padding: CGFloat = Constants.Spacing.xl,
        hasBorder: Bool = true,
        hasShadow: Bool = true,
        @ViewBuilder content: () -> Content
    ) {
        self.cornerRadius = cornerRadius
        self.padding = padding
        self.hasBorder = hasBorder
        self.hasShadow = hasShadow
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(padding)
            .glassEffect(
                cornerRadius: cornerRadius,
                hasBorder: hasBorder,
                hasShadow: hasShadow
            )
    }
}

// MARK: - View Extension for Glass Effect
extension View {
    /// Apply iOS 26 Liquid Glass effect to any view
    func glassEffect(
        cornerRadius: CGFloat = Constants.CornerRadius.card,
        hasBorder: Bool = true,
        hasShadow: Bool = true
    ) -> some View {
        self.modifier(LiquidGlassEffect(
            cornerRadius: cornerRadius,
            hasBorder: hasBorder,
            hasShadow: hasShadow
        ))
    }
    
    /// Conditional modifier
    @ViewBuilder
    func `if`<Transform: View>(_ condition: Bool, transform: (Self) -> Transform) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
}
