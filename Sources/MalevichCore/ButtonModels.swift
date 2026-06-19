public enum ButtonSize: Sendable {
    case small
    case medium
    case large
}

public enum ButtonVariant: Sendable {
    case primary
    case secondary
    case ghost
    case destructive
}

public enum ButtonState: Sendable {
    case normal
    case highlighted
    case disabled
    case loading
}

public struct IconToken: Equatable, Sendable {
    public let systemName: String

    public init(systemName: String) {
        self.systemName = systemName
    }
}

public struct ButtonConfiguration: Equatable, Sendable {
    public var title: String
    public var size: ButtonSize
    public var variant: ButtonVariant
    public var isLoading: Bool
    public var isEnabled: Bool
    public var leftIcon: IconToken?
    public var rightIcon: IconToken?

    public init(
        title: String,
        size: ButtonSize = .medium,
        variant: ButtonVariant = .primary,
        isLoading: Bool = false,
        isEnabled: Bool = true,
        leftIcon: IconToken? = nil,
        rightIcon: IconToken? = nil
    ) {
        self.title = title
        self.size = size
        self.variant = variant
        self.isLoading = isLoading
        self.isEnabled = isEnabled
        self.leftIcon = leftIcon
        self.rightIcon = rightIcon
    }
}

public struct ButtonResolvedStyle: Equatable, Sendable {
    public let backgroundColor: ColorToken
    public let titleColor: ColorToken
    public let borderColor: ColorToken
    public let borderWidth: Double
    public let height: Double
    public let padding: Double
    public let iconSize: Double
    public let typography: TextStyle
    public let cornerRadius: Double
    public let opacity: Double
    public let loaderColor: ColorToken

    public init(
        backgroundColor: ColorToken,
        titleColor: ColorToken,
        borderColor: ColorToken,
        borderWidth: Double,
        height: Double,
        padding: Double,
        iconSize: Double,
        typography: TextStyle,
        cornerRadius: Double,
        opacity: Double,
        loaderColor: ColorToken
    ) {
        self.backgroundColor = backgroundColor
        self.titleColor = titleColor
        self.borderColor = borderColor
        self.borderWidth = borderWidth
        self.height = height
        self.padding = padding
        self.iconSize = iconSize
        self.typography = typography
        self.cornerRadius = cornerRadius
        self.opacity = opacity
        self.loaderColor = loaderColor
    }
}
