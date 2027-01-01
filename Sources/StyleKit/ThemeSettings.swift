import SwiftUI

#if !os(tvOS)
@available(iOS 17, macOS 14, *)
public struct ThemeSettings: View {
    private var preferences: ThemePreferences

    public init(_ preferences: ThemePreferences) {
        self.preferences = preferences
    }

    public var body: some View {
        Section {
            Picker(selection: preferences.$selectedTheme) {
                Text("System", bundle: .module).tag(AppTheme.system)
                Text("Light", bundle: .module).tag(AppTheme.light)
                Text("Dark", bundle: .module).tag(AppTheme.dark)
            } label: {
                Text("Color Scheme", bundle: .module)
            }
            Picker(selection: preferences.$uiStyle) {
                Text("Brutal Nordic", bundle: .module).tag(UIStyle.brutalNordic)
                Text("Classic", bundle: .module).tag(UIStyle.classic)
                Text("Zoomer", bundle: .module).tag(UIStyle.zoomer)
                Text("Custom", bundle: .module).tag(UIStyle.custom)
            } label: {
                Text("Theme", bundle: .module)
            }
        } header: {
            Text("Appearance", bundle: .module)
        }

        if preferences.uiStyle == .custom {
            Section {
                Toggle(isOn: preferences.$customAccentColor) {
                    Text("Custom Accent", bundle: .module)
                }
                if preferences.customAccentColor {
                    ColorPicker(selection: accent(preferences.$accentLight, for: .light), supportsOpacity: false) {
                        Text("Light", bundle: .module)
                    }
                    ColorPicker(selection: accent(preferences.$accentDark, for: .dark), supportsOpacity: false) {
                        Text("Dark", bundle: .module)
                    }
                }
            } header: {
                Text("Accent Color", bundle: .module)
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
