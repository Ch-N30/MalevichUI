public struct Shadow: Equatable, Sendable {
    public let color: ColorToken
    public let opacity: Double
    public let radius: Double
    public let x: Double
    public let y: Double

    public init(color: ColorToken, opacity: Double, radius: Double, x: Double, y: Double) {
        self.color = color
        self.opacity = opacity
        self.radius = radius
        self.x = x
        self.y = y
    }
}

public enum Shadows {
    public static let none = Shadow(color: Palette.clear, opacity: 0, radius: 0, x: 0, y: 0)
    public static let elevated = Shadow(color: Palette.black, opacity: 0.16, radius: 16, x: 0, y: 8)
}
