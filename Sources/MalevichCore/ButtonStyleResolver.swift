public struct ButtonStyleResolver: Sendable {
    public init() {}

    public func resolve(
        configuration: ButtonConfiguration,
        theme: Theme,
        state: ButtonState
    ) -> ButtonResolvedStyle {
        let metrics = metrics(for: configuration.size)
        let colors = colors(for: configuration.variant, theme: theme, state: state)

        return ButtonResolvedStyle(
            backgroundColor: colors.background,
            titleColor: colors.title,
            borderColor: colors.border,
            borderWidth: colors.borderWidth,
            height: metrics.height,
            padding: metrics.padding,
            iconSize: metrics.iconSize,
            typography: metrics.typography,
            cornerRadius: metrics.cornerRadius,
            opacity: opacity(for: state),
            loaderColor: colors.title
        )
    }

    private func metrics(for size: ButtonSize) -> ButtonMetrics {
        switch size {
        case .small:
            ButtonMetrics(
                height: 32,
                padding: 12,
                iconSize: 16,
                typography: Typography.caption,
                cornerRadius: CornerRadius.small
            )
        case .medium:
            ButtonMetrics(
                height: 44,
                padding: 16,
                iconSize: 18,
                typography: Typography.body,
                cornerRadius: CornerRadius.medium
            )
        case .large:
            ButtonMetrics(
                height: 52,
                padding: 20,
                iconSize: 20,
                typography: Typography.title,
                cornerRadius: CornerRadius.large
            )
        }
    }

    private func colors(
        for variant: ButtonVariant,
        theme: Theme,
        state: ButtonState
    ) -> ButtonColors {
        let isPressed = state == .highlighted

        switch variant {
        case .primary:
            return ButtonColors(
                background: isPressed ? theme.accent.withAlpha(0.82) : theme.accent,
                title: Palette.white,
                border: Palette.clear,
                borderWidth: 0
            )
        case .secondary:
            return ButtonColors(
                background: isPressed ? theme.foreground.withAlpha(0.08) : theme.surface.withAlpha(0.08),
                title: theme.foreground,
                border: theme.border,
                borderWidth: 1
            )
        case .ghost:
            return ButtonColors(
                background: isPressed ? theme.foreground.withAlpha(0.08) : Palette.clear,
                title: theme.foreground,
                border: Palette.clear,
                borderWidth: 0
            )
        case .destructive:
            return ButtonColors(
                background: isPressed ? theme.destructive.withAlpha(0.82) : theme.destructive,
                title: Palette.white,
                border: Palette.clear,
                borderWidth: 0
            )
        }
    }

    private func opacity(for state: ButtonState) -> Double {
        switch state {
        case .normal, .highlighted:
            return 1
        case .disabled:
            return 0.44
        case .loading:
            return 0.72
        }
    }
}

private struct ButtonMetrics {
    let height: Double
    let padding: Double
    let iconSize: Double
    let typography: TextStyle
    let cornerRadius: Double
}

private struct ButtonColors {
    let background: ColorToken
    let title: ColorToken
    let border: ColorToken
    let borderWidth: Double
}
