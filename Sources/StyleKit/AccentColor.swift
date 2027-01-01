import SwiftUI

// Store opaque sRGB values without giving SwiftUI.Color a retroactive conformance.
extension Color {
    init(rgb: Int) {
        self.init(
            red: Double((rgb >> 16) & 255) / 255,
            green: Double((rgb >> 8) & 255) / 255,
            blue: Double(rgb & 255) / 255
        )
    }

    @available(iOS 17, macOS 14, tvOS 17, *)
    func rgb(for scheme: ColorScheme) -> Int {
        var environment = EnvironmentValues()
        environment.colorScheme = scheme
        let resolved = resolve(in: environment)
        func byte(_ value: Float) -> Int {
            Int((min(1, max(0, value)) * 255).rounded())
        }
        return byte(resolved.red) << 16 | byte(resolved.green) << 8 | byte(resolved.blue)
    }
}
