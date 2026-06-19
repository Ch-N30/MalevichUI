public protocol ThemeProvider: Sendable {
    var theme: Theme { get }
}

public struct StaticThemeProvider: ThemeProvider {
    public let theme: Theme

    public init(theme: Theme = .blackSquare) {
        self.theme = theme
    }
}
