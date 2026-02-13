//
//  Theme.swift
//  WellnessSignalAtlas
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI

struct Theme {
    // Colors
    static let primaryGreen = Color("PrimaryGreen")
    static let secondaryBlue = Color("SecondaryBlue")
    static let backgroundColor = Color("BackgroundColor")
    static let cardBackground = Color("CardBackground")
    static let textPrimary = Color("TextPrimary")
    static let textSecondary = Color("TextSecondary")
    static let successGreen = Color("SuccessGreen")
    static let warningOrange = Color("WarningOrange")
    static let errorRed = Color("ErrorRed")
    
    // Spacing
    static let spacing4: CGFloat = 4
    static let spacing8: CGFloat = 8
    static let spacing12: CGFloat = 12
    static let spacing16: CGFloat = 16
    static let spacing24: CGFloat = 24
    static let spacing32: CGFloat = 32
    
    // Corner Radius
    static let cornerRadiusSmall: CGFloat = 8
    static let cornerRadiusMedium: CGFloat = 12
    static let cornerRadiusLarge: CGFloat = 16
    
    // Font Sizes (iOS 15.6 compatible)
    static func largeTitle() -> Font { .largeTitle }
    static func title() -> Font { .title }
    static func title2() -> Font { .title2 }
    static func title3() -> Font { .title3 }
    static func headline() -> Font { .headline }
    static func body() -> Font { .body }
    static func callout() -> Font { .callout }
    static func subheadline() -> Font { .subheadline }
    static func footnote() -> Font { .footnote }
    static func caption() -> Font { .caption }
}
