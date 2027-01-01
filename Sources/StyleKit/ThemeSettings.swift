import SwiftUI

#if !os(tvOS)
@available(iOS 17, macOS 14, *)
public struct ThemeSettings: View {
    /// English by default. Supply display strings from the host app to override them.
    public struct Labels: Sendable {
        public var appearance = "Appearance"
        public var colorScheme = "Color Scheme"
        public var system = "System"
        public var light = "Light"
        public var dark = "Dark"
        public var theme = "Theme"
        public var brutalNordic = "Brutal Nordic"
        public var classic = "Classic"
        public var zoomer = "Zoomer"
        public var custom = "Custom"
        public var accentColor = "Accent Color"
        public var customAccent = "Custom Accent"

        public init() {}
    }

    private var preferences: ThemePreferences
    private let labels: Labels

    public init(_ preferences: ThemePreferences, labels: Labels = .init()) {
        self.preferences = preferences
        self.labels = labels
    }

    public var body: some View {
        Section {
            Picker(selection: preferences.$selectedTheme) {
                Text(verbatim: labels.system).tag(AppTheme.system)
                Text(verbatim: labels.light).tag(AppTheme.light)
                Text(verbatim: labels.dark).tag(AppTheme.dark)
            } label: {
                Text(verbatim: labels.colorScheme)
            }
            Picker(selection: preferences.$uiStyle) {
                Text(verbatim: labels.brutalNordic).tag(UIStyle.brutalNordic)
                Text(verbatim: labels.classic).tag(UIStyle.classic)
                Text(verbatim: labels.zoomer).tag(UIStyle.zoomer)
                Text(verbatim: labels.custom).tag(UIStyle.custom)
            } label: {
                Text(verbatim: labels.theme)
            }
        } header: {
            Text(verbatim: labels.appearance)
        }

        if preferences.uiStyle == .custom {
            Section {
                Toggle(isOn: preferences.$customAccentColor) {
                    Text(verbatim: labels.customAccent)
                }
                if preferences.customAccentColor {
                    ColorPicker(selection: accent(preferences.$accentLight, for: .light), supportsOpacity: false) {
                        Text(verbatim: labels.light)
                    }
                    ColorPicker(selection: accent(preferences.$accentDark, for: .dark), supportsOpacity: false) {
                        Text(verbatim: labels.dark)
                    }
                }
            } header: {
                Text(verbatim: labels.accentColor)
            }
        }
    }

    private func accent(_ value: Binding<Int?>, for scheme: ColorScheme) -> Binding<Color> {
        Binding(
            get: { Color(rgb: value.wrappedValue ?? Color("AccentColor").rgb(for: scheme)) },
            set: { value.wrappedValue = $0.rgb(for: scheme) }
        )
    }
}
#endif
