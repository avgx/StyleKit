import SwiftUI

/// A selectable shade of the Matrix palette. The surface style stays dark and glassy;
/// the shade controls the accent, button fill, glow and canvas tint.
public enum MatrixShade: String, CaseIterable, Sendable, Codable, Identifiable {
    case emerald = "Emerald"
    case azure = "Azure"
    case violet = "Violet"
    case amber = "Amber"

    public var id: String { rawValue }
    public var displayName: String { rawValue }

    public var palette: MatrixPalette {
        switch self {
        case .emerald:
            MatrixPalette(
                accent: Color(red: 0.16, green: 0.90, blue: 0.68),
                buttonFill: Color(red: 0.00, green: 0.44, blue: 0.34),
                buttonGradient: [
                    Color(red: 0.16, green: 0.62, blue: 0.50),
                    Color(red: 0.02, green: 0.40, blue: 0.32),
                ],
                panel: Color(red: 0.05, green: 0.10, blue: 0.11),
                glow: Color(red: 0.15, green: 0.80, blue: 0.62),
                canvasGradient: [
                    Color(red: 0.02, green: 0.07, blue: 0.09),
                    Color(red: 0.04, green: 0.16, blue: 0.17),
                    Color(red: 0.02, green: 0.08, blue: 0.11),
                ],
                border: Color.white.opacity(0.16),
                success: Color(red: 0.20, green: 0.86, blue: 0.55)
            )
        case .azure:
            // Deep indigo canvas and blue glass accents, following the Penumbra sample.
            MatrixPalette(
                accent: Color(red: 0.42, green: 0.56, blue: 0.98),
                buttonFill: Color(red: 0.33, green: 0.44, blue: 0.84),
                buttonGradient: [
                    Color(red: 0.43, green: 0.57, blue: 0.95),
                    Color(red: 0.27, green: 0.38, blue: 0.78),
                ],
                panel: Color(red: 0.07, green: 0.10, blue: 0.19),
                glow: Color(red: 0.24, green: 0.48, blue: 0.95),
                canvasGradient: [
                    Color(red: 0.03, green: 0.05, blue: 0.14),
                    Color(red: 0.05, green: 0.11, blue: 0.24),
                    Color(red: 0.04, green: 0.15, blue: 0.22),
                ],
                border: Color.white.opacity(0.16),
                success: Color(red: 0.20, green: 0.86, blue: 0.55)
            )
        case .violet:
            MatrixPalette(
                accent: Color(red: 0.72, green: 0.55, blue: 1.0),
                buttonFill: Color(red: 0.36, green: 0.26, blue: 0.70),
                buttonGradient: [
                    Color(red: 0.58, green: 0.45, blue: 0.92),
                    Color(red: 0.32, green: 0.22, blue: 0.62),
                ],
                panel: Color(red: 0.10, green: 0.08, blue: 0.18),
                glow: Color(red: 0.56, green: 0.36, blue: 0.92),
                canvasGradient: [
                    Color(red: 0.06, green: 0.04, blue: 0.13),
                    Color(red: 0.14, green: 0.09, blue: 0.26),
                    Color(red: 0.05, green: 0.08, blue: 0.16),
                ],
                border: Color.white.opacity(0.16),
                success: Color(red: 0.20, green: 0.86, blue: 0.55)
            )
        case .amber:
            MatrixPalette(
                accent: Color(red: 1.0, green: 0.77, blue: 0.36),
                buttonFill: Color(red: 0.60, green: 0.36, blue: 0.08),
                buttonGradient: [
                    Color(red: 0.85, green: 0.60, blue: 0.25),
                    Color(red: 0.56, green: 0.33, blue: 0.07),
                ],
                panel: Color(red: 0.13, green: 0.09, blue: 0.05),
                glow: Color(red: 0.95, green: 0.58, blue: 0.18),
                canvasGradient: [
                    Color(red: 0.10, green: 0.06, blue: 0.03),
                    Color(red: 0.20, green: 0.12, blue: 0.06),
                    Color(red: 0.07, green: 0.08, blue: 0.11),
                ],
                border: Color.white.opacity(0.16),
                success: Color(red: 0.20, green: 0.86, blue: 0.55)
            )
        }
    }
}

/// Resolved colors of one Matrix shade.
public struct MatrixPalette: Sendable, Equatable {
    public let accent: Color
    public let buttonFill: Color
    public let buttonGradient: [Color]
    public let panel: Color
    public let glow: Color
    public let canvasGradient: [Color]
    public let border: Color
    public let success: Color

    public init(
        accent: Color,
        buttonFill: Color,
        buttonGradient: [Color],
        panel: Color,
        glow: Color,
        canvasGradient: [Color],
        border: Color,
        success: Color
    ) {
        self.accent = accent
        self.buttonFill = buttonFill
        self.buttonGradient = buttonGradient
        self.panel = panel
        self.glow = glow
        self.canvasGradient = canvasGradient
        self.border = border
        self.success = success
    }
}
