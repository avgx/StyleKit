import SwiftUI

/// The color scheme is independent of the interface style.
public enum AppTheme: String, CaseIterable, Sendable, Codable, Identifiable {
    case system = "System"
    case light = "Light"
    case dark = "Dark"

    public var id: Self { self }

    public var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }
}

public enum UIStyle: String, CaseIterable, Sendable, Codable, Identifiable {
    case brutalNordic
    case classic
    case zoomer
    case custom

    public var id: Self { self }

    public var rowBackground: AnyShapeStyle? {
        switch self {
        case .brutalNordic, .custom: nil
        case .classic: AnyShapeStyle(.regularMaterial)
        case .zoomer: AnyShapeStyle(Color.accentColor.opacity(0.12).gradient)
        }
    }

    public var cardBackground: AnyShapeStyle {
        rowBackground ?? AnyShapeStyle(.background)
    }
}

public extension EnvironmentValues {
    @Entry var uiStyle: UIStyle = .brutalNordic
}
