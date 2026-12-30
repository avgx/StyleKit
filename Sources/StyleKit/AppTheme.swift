import SwiftUI

/// Appearance mode of the app.
public enum Appearance: String, CaseIterable, Sendable, Codable {
    case system = "System"
    case light = "Light"
    case dark = "Dark"

    public var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }
}

/// Theme family selected by the user.
public enum Palette: String, CaseIterable, Sendable, Codable {
    case matrix = "Matrix"
}

/// Stored theme choice. `Matrix` is a dark palette with a selectable shade.
public enum AppTheme: String, CaseIterable, Sendable, Codable, Identifiable {
    case system = "System"
    case light = "Light"
    case dark = "Dark"
    case matrix = "Matrix"

    public var id: String { rawValue }

    public var appearance: Appearance {
        switch self {
        case .system: .system
        case .light: .light
        case .dark, .matrix: .dark
        }
    }

    public var colorScheme: ColorScheme? { appearance.colorScheme }

    public var palette: Palette? {
        self == .matrix ? .matrix : nil
    }
}
