import SwiftUI

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

extension Color {
    /// Multiplies RGB components by `factor`, keeping alpha. Used to derive a button gradient from a custom accent.
    func scaledBrightness(_ factor: CGFloat) -> Color {
        #if canImport(UIKit)
        let base = UIColor(self)
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        guard base.getRed(&red, green: &green, blue: &blue, alpha: &alpha) else { return self }
        return Color(uiColor: UIColor(
            red: clamp(red * factor),
            green: clamp(green * factor),
            blue: clamp(blue * factor),
            alpha: alpha
        ))
        #elseif canImport(AppKit)
        guard let base = NSColor(self).usingColorSpace(.deviceRGB) else { return self }
        return Color(nsColor: NSColor(
            deviceRed: clamp(base.redComponent * factor),
            green: clamp(base.greenComponent * factor),
            blue: clamp(base.blueComponent * factor),
            alpha: base.alphaComponent
        ))
        #else
        return self
        #endif
    }

    private func clamp(_ value: CGFloat) -> CGFloat {
        min(max(value, 0), 1)
    }
}
