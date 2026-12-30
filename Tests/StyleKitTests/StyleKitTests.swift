import SwiftUI
import Testing
@testable import StyleKit

@Test func storedThemeChoices() {
    #expect(AppTheme.allCases.map(\.rawValue) == ["System", "Light", "Dark", "Matrix"])
    #expect(AppTheme(rawValue: "Matrix")?.colorScheme == .dark)
    #expect(AppTheme.system.colorScheme == nil)
    #expect(AppTheme.light.colorScheme == .light)
    #expect(AppTheme.dark.colorScheme == .dark)
    #expect(AppTheme.matrix.palette == .matrix)
    #expect(AppTheme.light.palette == nil)
}

@Test func onlyMatrixOverridesSystemColors() {
    let plain = Theme(theme: .system)
    #expect(plain.accent == nil)
    #expect(plain.buttonFill == nil)
    #expect(plain.panel == nil)
    #expect(plain.isMatrix == false)

    for shade in MatrixShade.allCases {
        let theme = Theme(theme: .matrix, matrixShade: shade)
        #expect(theme.isMatrix)
        #expect(theme.accent != nil)
        #expect(theme.buttonFill != nil)
        #expect(theme.panel != nil)
        #expect(theme.buttonGradient.count == 2)
        #expect(theme.canvasGradient.count == 3)
        #expect(theme.matrixShade == shade)
    }
}

@Test func matrixShadeListIsStable() {
    #expect(MatrixShade.allCases.map(\.rawValue) == ["Emerald", "Azure", "Violet", "Amber"])
    let azure = Theme(theme: .matrix, matrixShade: .azure)
    #expect(azure.accent == MatrixShade.azure.palette.accent)
    #expect(azure.matrixShade.displayName == "Azure")
}


@Test func customAccentResolvesByColorSchemeAndOverridesMatrixAccent() {
    let accent = CustomAccent(light: .orange, dark: .yellow)
    let system = Theme(theme: .system, customAccent: accent)
    #expect(system.resolvedAccent(for: .light) == .orange)
    #expect(system.resolvedAccent(for: .dark) == .yellow)
    #expect(system.resolvedButtonGradient(for: .dark).isEmpty)

    let matrix = Theme(theme: .matrix, matrixShade: .azure, customAccent: accent)
    #expect(matrix.accent == MatrixShade.azure.palette.accent)
    #expect(matrix.resolvedAccent(for: .dark) == .yellow)
    #expect(matrix.resolvedAccent(for: .light) == .orange)
    #expect(matrix.resolvedButtonGradient(for: .dark).first == .yellow)
    #expect(matrix.resolvedButtonGradient(for: .dark).count == 2)
    #expect(matrix.resolvedGlow(for: .dark) == .yellow)
}

@Test func withoutCustomAccentThemeKeepsPaletteAccent() {
    let theme = Theme(theme: .matrix, matrixShade: .violet)
    #expect(theme.customAccent == nil)
    #expect(theme.resolvedAccent(for: .dark) == MatrixShade.violet.palette.accent)
    #expect(theme.resolvedButtonGradient(for: .dark) == MatrixShade.violet.palette.buttonGradient)
}
