import SwiftUI
import Testing
@testable import StyleKit

@MainActor
struct StyleKitTests {
    private func withDefaults(_ check: (UserDefaults) -> Void) {
        let suite = "StyleKitTests.\(UUID().uuidString)"
        let store = UserDefaults(suiteName: suite)!
        defer { store.removePersistentDomain(forName: suite) }
        check(store)
    }

    @Test func defaultsUseSystemAppearanceAndBrutalNordic() {
        withDefaults { store in
            let settings = ThemePreferences("test", store: store)
            #expect(settings.selectedTheme == .system)
            #expect(settings.selectedTheme.colorScheme == nil)
            #expect(settings.uiStyle == .brutalNordic)
            #expect(settings.uiStyle.rowBackground == nil)
            #expect(settings.customAccent == nil)
            #expect(EnvironmentValues().uiStyle == .brutalNordic)
        }
    }

    @Test func styleIsIndependentOfAppearance() {
        withDefaults { store in
            store.set("Dark", forKey: "first.theme")
            let settings = ThemePreferences("first", store: store)
            #expect(settings.selectedTheme.colorScheme == .dark)
            settings.uiStyle = .classic
            #expect(settings.uiStyle.rowBackground != nil)
            settings.selectedTheme = .light
            let nextWindow = ThemePreferences("first", store: store)
            #expect(nextWindow.uiStyle == .classic)
            #expect(nextWindow.selectedTheme.colorScheme == .light)
            #expect(ThemePreferences("second", store: store).uiStyle == .brutalNordic)
        }
    }

    @Test func customAccentSurvivesSwitchingStylesAndRelaunch() {
        withDefaults { store in
            let settings = ThemePreferences("test", store: store)
            settings.uiStyle = .custom
            settings.accentLight = 0xB85400
            settings.accentDark = 0xFFA24A
            #expect(settings.customAccent == nil)
            settings.customAccentColor = true
            for style in [UIStyle.brutalNordic, .classic, .zoomer] {
                settings.uiStyle = style
                #expect(settings.customAccent == nil)
            }
            settings.uiStyle = .custom
            let restored = ThemePreferences("test", store: store)
            #expect(restored.customAccent?.color(for: .light) == Color(rgb: 0xB85400))
            #expect(restored.customAccent?.color(for: .dark) == Color(rgb: 0xFFA24A))
            restored.customAccentColor = false
            #expect(restored.customAccent == nil)
            #expect(restored.accentDark == 0xFFA24A)
        }
    }

    @Test func accentFollowsEffectiveScheme() throws {
        let accent = CustomAccent(light: .orange, dark: .purple)

        func pixels(of view: some View) throws -> Data {
            let renderer = ImageRenderer(content: view.frame(width: 1, height: 1))
            return try #require(renderer.cgImage?.dataProvider?.data) as Data
        }

        for system in [ColorScheme.light, .dark] {
            for theme in AppTheme.allCases {
                let sample = Color.accentColor
                    .appTheme(theme, customAccent: accent)
                    .environment(\.colorScheme, system)
                let expected = theme.colorScheme ?? system
                let swatch = accent.color(for: expected).environment(\.colorScheme, system)
                #expect(try pixels(of: sample) == pixels(of: swatch))
            }
        }
    }

    @available(iOS 17, macOS 14, tvOS 17, *)
    @Test func colorPickerRoundTrip() {
        for rgb in [0, 0xFFFFFF, 0x0068B8, 0x23AEFF, 0xB85400, 0xFFA24A] {
            #expect(Color(rgb: rgb).rgb(for: .light) == rgb)
            #expect(Color(rgb: rgb).rgb(for: .dark) == rgb)
        }
    }
}
