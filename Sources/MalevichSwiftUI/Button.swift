import MalevichCore
import SwiftUI

public struct Button: View {
    private let configuration: ButtonConfiguration
    private let theme: Theme
    private let resolver: ButtonStyleResolver
    private let action: () -> Void

    @GestureState private var isPressed = false

    public init(
        _ title: String,
        size: ButtonSize = .medium,
        variant: ButtonVariant = .primary,
        isLoading: Bool = false,
        isEnabled: Bool = true,
        leftIcon: IconToken? = nil,
        rightIcon: IconToken? = nil,
        theme: Theme = .blackSquare,
        action: @escaping () -> Void
    ) {
        self.configuration = ButtonConfiguration(
            title: title,
            size: size,
            variant: variant,
            isLoading: isLoading,
            isEnabled: isEnabled,
            leftIcon: leftIcon,
            rightIcon: rightIcon
        )
        self.theme = theme
        self.resolver = ButtonStyleResolver()
        self.action = action
    }

    public init(
        configuration: ButtonConfiguration,
        theme: Theme = .blackSquare,
        resolver: ButtonStyleResolver = ButtonStyleResolver(),
        action: @escaping () -> Void
    ) {
        self.configuration = configuration
        self.theme = theme
        self.resolver = resolver
        self.action = action
    }

    public var body: some View {
        let style = resolver.resolve(
            configuration: configuration,
            theme: theme,
            state: currentState
        )

        SwiftUI.Button(action: action) {
            content(style: style)
                .frame(height: style.height)
                .padding(.horizontal, style.padding)
                .background(Color(token: style.backgroundColor))
                .foregroundStyle(Color(token: style.titleColor))
                .overlay {
                    RoundedRectangle(cornerRadius: style.cornerRadius)
                        .stroke(Color(token: style.borderColor), lineWidth: style.borderWidth)
                }
                .clipShape(RoundedRectangle(cornerRadius: style.cornerRadius))
                .opacity(style.opacity)
        }
        .buttonStyle(.plain)
        .disabled(!configuration.isEnabled || configuration.isLoading)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .updating($isPressed) { _, state, _ in
                    state = true
                }
        )
        .accessibilityLabel(configuration.title)
        .accessibilityAddTraits(.isButton)
    }

    @ViewBuilder
    private func content(style: ButtonResolvedStyle) -> some View {
        HStack(spacing: Spacing.small) {
            if configuration.isLoading {
                ProgressView()
                    .tint(Color(token: style.loaderColor))
            } else {
                if let leftIcon = configuration.leftIcon {
                    Image(systemName: leftIcon.systemName)
                        .font(.system(size: style.iconSize, weight: .semibold))
                }

                Text(configuration.title)
                    .font(.system(size: style.typography.fontSize, weight: Font.Weight(style.typography.weight)))
                    .lineLimit(1)

                if let rightIcon = configuration.rightIcon {
                    Image(systemName: rightIcon.systemName)
                        .font(.system(size: style.iconSize, weight: .semibold))
                }
            }
        }
    }

    private var currentState: ButtonState {
        if configuration.isLoading {
            return .loading
        }
        if !configuration.isEnabled {
            return .disabled
        }
        if isPressed {
            return .highlighted
        }
        return .normal
    }
}
