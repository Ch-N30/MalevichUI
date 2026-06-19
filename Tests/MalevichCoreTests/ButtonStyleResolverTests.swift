import Testing
@testable import MalevichCore

@Suite
struct ButtonStyleResolverTests {
    private let resolver = ButtonStyleResolver()
    private let theme = Theme.blackSquare

    @Test
    func primaryLargeButtonResolvesExpectedMetricsAndColors() {
        let configuration = ButtonConfiguration(
            title: "Continue",
            size: .large,
            variant: .primary
        )

        let style = resolver.resolve(
            configuration: configuration,
            theme: theme,
            state: .normal
        )

        #expect(style.backgroundColor == theme.accent)
        #expect(style.titleColor == Palette.white)
        #expect(style.borderWidth == 0)
        #expect(style.height == 52)
        #expect(style.padding == 20)
        #expect(style.iconSize == 20)
        #expect(style.typography == Typography.title)
        #expect(style.cornerRadius == CornerRadius.large)
        #expect(style.opacity == 1)
    }

    @Test
    func disabledStateReducesOpacityWithoutChangingVariantColors() {
        let configuration = ButtonConfiguration(
            title: "Continue",
            variant: .primary,
            isEnabled: false
        )

        let style = resolver.resolve(
            configuration: configuration,
            theme: theme,
            state: .disabled
        )

        #expect(style.backgroundColor == theme.accent)
        #expect(style.titleColor == Palette.white)
        #expect(style.opacity == 0.44)
    }

    @Test
    func destructiveVariantUsesThemeDestructiveColor() {
        let configuration = ButtonConfiguration(
            title: "Delete",
            variant: .destructive
        )

        let style = resolver.resolve(
            configuration: configuration,
            theme: theme,
            state: .normal
        )

        #expect(style.backgroundColor == theme.destructive)
        #expect(style.titleColor == Palette.white)
        #expect(style.borderWidth == 0)
    }

    @Test
    func ghostVariantHasTransparentBackgroundAndNoBorder() {
        let configuration = ButtonConfiguration(
            title: "Cancel",
            variant: .ghost
        )

        let style = resolver.resolve(
            configuration: configuration,
            theme: theme,
            state: .normal
        )

        #expect(style.backgroundColor == Palette.clear)
        #expect(style.titleColor == theme.foreground)
        #expect(style.borderColor == Palette.clear)
        #expect(style.borderWidth == 0)
    }
}
