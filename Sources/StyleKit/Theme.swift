import SwiftUI

public struct CustomAccent: Sendable, Equatable {
    public var light: Color
    public var dark: Color

    public init(light: Color, dark: Color) {
        self.light = light
        self.dark = dark
    }

    public func color(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? dark : light
    }
}

/// Use the same prefix in the main window and in Settings.
public struct ThemePreferences: DynamicProperty {
    @AppStorage var selectedTheme: AppTheme
    @AppStorage var uiStyle: UIStyle
    @AppStorage var customAccentColor: Bool
    @AppStorage var accentLight: Int?
    @AppStorage var accentDark: Int?

    public init(_ prefix: String, store: UserDefaults? = nil) {
        _selectedTheme = AppStorage(wrappedValue: .system, "\(prefix).theme", store: store)
        _uiStyle = AppStorage(wrappedValue: .brutalNordic, "\(prefix).uiStyle", store: store)
        _customAccentColor = AppStorage(wrappedValue: false, "\(prefix).customAccentColor", store: store)
        _accentLight = AppStorage("\(prefix).accentLight", store: store)
        _accentDark = AppStorage("\(prefix).accentDark", store: store)
    }

    var customAccent: CustomAccent? {
        guard uiStyle == .custom, customAccentColor else { return nil }
        return CustomAccent(
            light: accentLight.map(Color.init(rgb:)) ?? .accentColor,
            dark: accentDark.map(Color.init(rgb:)) ?? .accentColor
        )
    }
}

public extension View {
    func appTheme(_ preferences: ThemePreferences) -> some View {
        modifier(StoredTheme(preferences: preferences))
    }

    /// For apps that manage their own settings.
    func appTheme(_ theme: AppTheme, customAccent: CustomAccent? = nil) -> some View {
        modifier(ThemeModifier(theme: theme, customAccent: customAccent))
    }
}

private struct StoredTheme: ViewModifier {
    var preferences: ThemePreferences

    func body(content: Content) -> some View {
        content
            .environment(\.uiStyle, preferences.uiStyle)
            .appTheme(preferences.selectedTheme, customAccent: preferences.customAccent)
    }
}

private struct ThemeModifier: ViewModifier {
    let theme: AppTheme
    let customAccent: CustomAccent?
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        content
            .preferredColorScheme(theme.colorScheme)
            .accentColor(customAccent?.color(for: theme.colorScheme ?? colorScheme))
    }
}
