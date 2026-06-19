#if canImport(UIKit)
import MalevichCore
import UIKit

public final class Button: UIButton {
    public var configurationModel: ButtonConfiguration {
        didSet {
            isEnabled = configurationModel.isEnabled && !configurationModel.isLoading
            applyConfiguration()
        }
    }

    public var theme: Theme {
        didSet { applyConfiguration() }
    }

    private let resolver: ButtonStyleResolver
    private let contentStack = UIStackView()
    private let titleView = UILabel()
    private let leftIconView = UIImageView()
    private let rightIconView = UIImageView()
    private let activityIndicator = UIActivityIndicatorView(style: .medium)

    public init(
        _ title: String,
        size: ButtonSize = .medium,
        variant: ButtonVariant = .primary,
        theme: Theme = .blackSquare,
        action: UIAction? = nil
    ) {
        self.configurationModel = ButtonConfiguration(title: title, size: size, variant: variant)
        self.theme = theme
        self.resolver = ButtonStyleResolver()
        super.init(frame: .zero)
        setup()
        if let action {
            addAction(action, for: .primaryActionTriggered)
        }
        applyConfiguration()
    }

    public init(
        configuration: ButtonConfiguration,
        theme: Theme = .blackSquare,
        resolver: ButtonStyleResolver = ButtonStyleResolver()
    ) {
        self.configurationModel = configuration
        self.theme = theme
        self.resolver = resolver
        super.init(frame: .zero)
        setup()
        applyConfiguration()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        nil
    }

    public override var isHighlighted: Bool {
        didSet { applyConfiguration() }
    }

    public override var isEnabled: Bool {
        didSet { applyConfiguration() }
    }

    public override var intrinsicContentSize: CGSize {
        let style = resolvedStyle()
        let stackSize = contentStack.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize)
        return CGSize(
            width: stackSize.width + CGFloat(style.padding * 2),
            height: CGFloat(style.height)
        )
    }

    private func setup() {
        translatesAutoresizingMaskIntoConstraints = false
        clipsToBounds = false
        accessibilityTraits.insert(.button)

        contentStack.axis = .horizontal
        contentStack.alignment = .center
        contentStack.spacing = Spacing.small
        contentStack.isUserInteractionEnabled = false
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        titleView.textAlignment = .center
        titleView.numberOfLines = 1
        titleView.setContentCompressionResistancePriority(.required, for: .horizontal)

        [leftIconView, titleView, activityIndicator, rightIconView].forEach(contentStack.addArrangedSubview)
        addSubview(contentStack)

        NSLayoutConstraint.activate([
            contentStack.centerXAnchor.constraint(equalTo: centerXAnchor),
            contentStack.centerYAnchor.constraint(equalTo: centerYAnchor),
            contentStack.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: Spacing.small),
            contentStack.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -Spacing.small),
            heightAnchor.constraint(greaterThanOrEqualToConstant: 0)
        ])
    }

    private func applyConfiguration() {
        let style = resolvedStyle()
        backgroundColor = UIColor(token: style.backgroundColor)
        alpha = CGFloat(style.opacity)
        layer.cornerRadius = CGFloat(style.cornerRadius)
        layer.borderColor = UIColor(token: style.borderColor).cgColor
        layer.borderWidth = CGFloat(style.borderWidth)

        titleView.text = configurationModel.title
        titleView.textColor = UIColor(token: style.titleColor)
        titleView.font = UIFont.systemFont(
            ofSize: CGFloat(style.typography.fontSize),
            weight: UIFont.Weight(style.typography.weight)
        )
        accessibilityLabel = configurationModel.title

        configureIcon(leftIconView, icon: configurationModel.leftIcon, style: style)
        configureIcon(rightIconView, icon: configurationModel.rightIcon, style: style)

        activityIndicator.color = UIColor(token: style.loaderColor)
        if configurationModel.isLoading {
            activityIndicator.startAnimating()
        } else {
            activityIndicator.stopAnimating()
        }
        activityIndicator.isHidden = !configurationModel.isLoading
        titleView.isHidden = configurationModel.isLoading
        leftIconView.isHidden = configurationModel.isLoading || configurationModel.leftIcon == nil
        rightIconView.isHidden = configurationModel.isLoading || configurationModel.rightIcon == nil

        invalidateIntrinsicContentSize()
        setNeedsLayout()
    }

    private func configureIcon(
        _ imageView: UIImageView,
        icon: IconToken?,
        style: ButtonResolvedStyle
    ) {
        guard let icon else {
            imageView.image = nil
            imageView.isHidden = true
            return
        }

        let configuration = UIImage.SymbolConfiguration(
            pointSize: CGFloat(style.iconSize),
            weight: .semibold
        )
        imageView.image = UIImage(systemName: icon.systemName, withConfiguration: configuration)
        imageView.tintColor = UIColor(token: style.titleColor)
        imageView.contentMode = .scaleAspectFit
        imageView.isHidden = false
    }

    private func resolvedStyle() -> ButtonResolvedStyle {
        resolver.resolve(
            configuration: configurationModel,
            theme: theme,
            state: currentState()
        )
    }

    private func currentState() -> ButtonState {
        if configurationModel.isLoading {
            return .loading
        }
        if !configurationModel.isEnabled || !isEnabled {
            return .disabled
        }
        if isHighlighted {
            return .highlighted
        }
        return .normal
    }
}
#endif
