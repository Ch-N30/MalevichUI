#if canImport(UIKit)
import MalevichCore
import UIKit

public final class Square: UIView {
    public var style: SquareStyle {
        didSet { applyStyle() }
    }

    public var theme: Theme {
        didSet { applyStyle() }
    }

    public init(style: SquareStyle = .square, theme: Theme = .blackSquare) {
        self.style = style
        self.theme = theme
        super.init(frame: .zero)
        setup()
        applyStyle()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        nil
    }

    private func setup() {
        translatesAutoresizingMaskIntoConstraints = false
        clipsToBounds = false
        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalTo: heightAnchor)
        ])
    }

    private func applyStyle() {
        backgroundColor = UIColor(token: theme.surface)
        layer.borderColor = UIColor(token: theme.border).cgColor
        layer.borderWidth = 1

        switch style {
        case .square:
            layer.cornerRadius = CornerRadius.square
            layer.shadowOpacity = 0
        case .elevated:
            layer.cornerRadius = CornerRadius.medium
            layer.shadowColor = UIColor(token: Shadows.elevated.color).cgColor
            layer.shadowOpacity = Float(Shadows.elevated.opacity)
            layer.shadowRadius = CGFloat(Shadows.elevated.radius)
            layer.shadowOffset = CGSize(width: Shadows.elevated.x, height: Shadows.elevated.y)
        case .glass:
            layer.cornerRadius = CornerRadius.medium
            if #available(iOS 26, *) {
                backgroundColor = UIColor(token: theme.surface.withAlpha(0.72))
            } else {
                backgroundColor = UIColor(token: theme.surface.withAlpha(0.92))
            }
        }
    }
}
#endif
