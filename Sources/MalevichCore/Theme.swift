public struct Theme: Equatable, Sendable {
    public let name: String
    public let background: ColorToken
    public let surface: ColorToken
    public let foreground: ColorToken
    public let accent: ColorToken
    public let destructive: ColorToken
    public let border: ColorToken

    public init(
        name: String,
        background: ColorToken,
        surface: ColorToken,
        foreground: ColorToken,
        accent: ColorToken,
        destructive: ColorToken,
        border: ColorToken
    ) {
        self.name = name
        self.background = background
        self.surface = surface
        self.foreground = foreground
        self.accent = accent
        self.destructive = destructive
        self.border = border
    }
}

public extension Theme {
    static let blackSquare = Theme(
        name: "Black Square",
        background: Palette.white,
        surface: Palette.black,
        foreground: Palette.white,
        accent: Palette.red,
        destructive: Palette.red,
        border: Palette.black
    )

    static let whiteOnWhite = Theme(
        name: "White on White",
        background: Palette.white,
        surface: Palette.white,
        foreground: Palette.black,
        accent: Palette.blue,
        destructive: Palette.red,
        border: Palette.black.withAlpha(0.18)
    )

    static let suprematist = Theme(
        name: "Suprematist",
        background: Palette.white,
        surface: Palette.yellow,
        foreground: Palette.black,
        accent: Palette.blue,
        destructive: Palette.red,
        border: Palette.black
    )
}
