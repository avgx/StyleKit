# StyleKit

StyleKit keeps a SwiftUI app’s color scheme, interface style and accent colors in sync across windows. It defaults to the system color scheme, the **Brutal Nordic** style and the app’s own accent color.

## Installation

Add the package to your SwiftPM dependencies and the `StyleKit` product to your target.

```swift
.package(url: "https://github.com/avgx/StyleKit.git", from: "0.4.0")
```

```swift
.product(name: "StyleKit", package: "StyleKit")
```

The package requires Swift tools 6.2 and supports iOS 16, macOS 13 and tvOS 16 or later. The built-in settings form requires iOS 17 or macOS 14. On tvOS use your own controls.

## Shared settings

Apply `.appTheme` once at the root of each window. Use the same preferences prefix in the main window and Settings to share saved choices. The prefix is part of the keys in `UserDefaults`, so keep it stable across releases.

```swift
import SwiftUI
import StyleKit

extension ThemePreferences {
    static var demo: Self { Self("demo.app") }
}

struct HomeView: View {
    var body: some View {
        Button("Continue") {}
            .buttonStyle(.borderedProminent)
            .appTheme(.demo)
    }
}

struct DisplaySettings: View {
    var body: some View {
        Form {
            ThemeSettings(.demo)
        }
        .appTheme(.demo)
    }
}
```

The color scheme can follow the system or stay light or dark. Choose **Custom** and enable **Custom Accent** to pick separate colors for light and dark appearances. Switching to a preset restores the app accent and keeps the saved colors. The color pickers use the app’s `AccentColor` asset for initial swatches.

## Labels supplied by the app

`ThemeSettings` displays the supplied strings verbatim. All labels default to English. StyleKit ships no localization resources. You can supply constants or look up strings in your app’s own bundle before passing them in.

```swift
extension ThemeSettings.Labels {
    static let demo: Self = {
        var labels = Self()
        labels.appearance = "Display"
        labels.theme = "Interface style"
        labels.brutalNordic = "Minimal"
        return labels
    }()
}

struct CustomDisplaySettings: View {
    var body: some View {
        Form {
            ThemeSettings(.demo, labels: .demo)
        }
        .appTheme(.demo)
    }
}
```

The other labels retain their English defaults. Each app controls its own wording without changing the stored preference values.

## Optional card backgrounds

Read the selected style only where a view needs custom decoration. Brutal Nordic and Custom use the standard background. Classic uses material and Zoomer uses a subtle accent gradient.

```swift
struct DeviceCard: View {
    @Environment(\.uiStyle) private var style

    var body: some View {
        Text("Front door")
            .padding()
            .background(style.cardBackground, in: RoundedRectangle(cornerRadius: 12))
    }
}
```

## Bring your own settings

If the app already manages its preferences, pass a color scheme choice and an optional accent pair directly.

```swift
struct Dashboard: View {
    var body: some View {
        Text("Dashboard")
            .appTheme(.system, customAccent: CustomAccent(light: .indigo, dark: .mint))
    }
}
```
