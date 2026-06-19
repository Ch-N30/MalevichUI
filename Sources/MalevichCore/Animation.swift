public struct Motion: Equatable, Sendable {
    public let duration: Double
    public let damping: Double

    public init(duration: Double, damping: Double) {
        self.duration = duration
        self.damping = damping
    }
}

public enum Animation {
    public static let instant = Motion(duration: 0, damping: 1)
    public static let fast = Motion(duration: 0.16, damping: 1)
    public static let expressive = Motion(duration: 0.28, damping: 0.82)
}
