public enum FontWeight: String, Sendable {
    case regular
    case medium
    case semibold
    case bold
}

public struct TextStyle: Equatable, Sendable {
    public let fontSize: Double
    public let lineHeight: Double
    public let weight: FontWeight

    public init(fontSize: Double, lineHeight: Double, weight: FontWeight) {
        self.fontSize = fontSize
        self.lineHeight = lineHeight
        self.weight = weight
    }
}

public enum Typography {
    public static let caption = TextStyle(fontSize: 12, lineHeight: 16, weight: .medium)
    public static let body = TextStyle(fontSize: 15, lineHeight: 20, weight: .semibold)
    public static let title = TextStyle(fontSize: 17, lineHeight: 24, weight: .semibold)
}
