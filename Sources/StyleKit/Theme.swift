import SwiftUI

/// Resolved theme tokens for the current app theme and Matrix shade.
public struct Theme: Sendable, Equatable {
    public let theme: AppTheme
    public let matrixShade: MatrixShade

    public init(theme: AppTheme, matrixShade: MatrixShade = .emerald) {
        self.theme = theme
        self.matrixShade = matrixShade
    }

    public var appearance: Appearance { theme.appearance }
    public var palette: Palette? { theme.palette }
    public var isMatrix: Bool { palette == .matrix }
    public var colorScheme: ColorScheme? { appearance.colorScheme }

    public var matrixPalette: MatrixPalette? {
        isMatrix ? matrixShade.palette : nil
    }

    public var accent: Color? { matrixPalette?.accent }
    public var buttonFill: Color? { matrixPalette?.buttonFill }
    public var buttonGradient: [Color] { matrixPalette?.buttonGradient ?? [] }
    public var panel: Color? { matrixPalette?.panel }
    public var glow: Color { matrixPalette?.glow ?? .clear }
    public var canvasGradient: [Color] { matrixPalette?.canvasGradient ?? [] }
    public var border: Color { matrixPalette?.border ?? .clear }
    public var success: Color { matrixPalette?.success ?? .green }

    public var cardBackground: AnyShapeStyle {
        isMatrix ? AnyShapeStyle(.ultraThinMaterial) : AnyShapeStyle(.background)
    }
}

private struct StyleThemeKey: EnvironmentKey {
    static let defaultValue = Theme(theme: .system)
}

public extension EnvironmentValues {
    var styleTheme: Theme {
        get { self[StyleThemeKey.self] }
        set { self[StyleThemeKey.self] = newValue }
    }
}

public extension View {
    /// Applies the stored theme choice, its Matrix shade and the matching color scheme.
    func appTheme(_ theme: AppTheme, matrixShade: MatrixShade = .emerald) -> some View {
        styleTheme(Theme(theme: theme, matrixShade: matrixShade))
    }

    /// Applies a resolved theme.
    func styleTheme(_ theme: Theme) -> some View {
        environment(\.styleTheme, theme)
            .preferredColorScheme(theme.colorScheme)
            .tint(theme.accent)
    }

    /// Primary action style: a tinted glass capsule in Matrix, system prominent button otherwise.
    func themedProminentButton() -> some View {
        modifier(ThemedProminentButtonModifier())
    }

    /// Canvas style: a layered dark gradient with shade glows in Matrix, unchanged otherwise.
    func themedCanvas() -> some View {
        modifier(ThemedCanvasModifier())
    }
}

private struct ThemedProminentButtonModifier: ViewModifier {
    @Environment(\.styleTheme) private var theme

    @ViewBuilder
    func body(content: Content) -> some View {
        if theme.isMatrix {
            content.buttonStyle(MatrixProminentButtonStyle(theme: theme))
        } else {
            content.buttonStyle(.borderedProminent)
        }
    }
}

private struct MatrixProminentButtonStyle: ButtonStyle {
    let theme: Theme
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.body.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, 20)
            .padding(.vertical, 13)
            .background {
                Capsule(style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: theme.buttonGradient,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            .overlay {
                Capsule(style: .continuous)
                    .strokeBorder(.white.opacity(0.22), lineWidth: 0.75)
            }
            .shadow(color: theme.glow.opacity(0.28), radius: 14, x: 0, y: 6)
            .opacity(isEnabled ? (configuration.isPressed ? 0.82 : 1) : 0.45)
            .scaleEffect(configuration.isPressed ? 0.985 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

private struct ThemedCanvasModifier: ViewModifier {
    @Environment(\.styleTheme) private var theme

    @ViewBuilder
    func body(content: Content) -> some View {
        if theme.isMatrix {
            content
                .scrollContentBackground(.hidden)
                .background {
                    MatrixCanvasBackground(theme: theme)
                        .ignoresSafeArea()
                }
        } else {
            content
        }
    }
}

private struct MatrixCanvasBackground: View {
    let theme: Theme

    var body: some View {
        ZStack {
            LinearGradient(
                colors: theme.canvasGradient.isEmpty ? [.black] : theme.canvasGradient,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            RadialGradient(
                colors: [theme.glow.opacity(0.32), .clear],
                center: .topTrailing,
                startRadius: 12,
                endRadius: 460
            )
            RadialGradient(
                colors: [theme.glow.opacity(0.16), .clear],
                center: .bottomLeading,
                startRadius: 12,
                endRadius: 420
            )
        }
        .background(Color(red: 0.02, green: 0.03, blue: 0.07))
    }
}
