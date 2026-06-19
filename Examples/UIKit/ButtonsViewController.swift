import UIKit
import MalevichUI

final class ButtonsViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let square = MalevichUIKit.Square(style: .elevated, theme: .blackSquare)
        view.addSubview(square)

        let titleLabel = UILabel()
        titleLabel.text = "MalevichUI UIKit"
        titleLabel.textAlignment = .center
        titleLabel.font = .boldSystemFont(ofSize: 20)

        let continueButton = MalevichUIKit.Button(
            "Continue",
            size: .large,
            variant: .primary,
            theme: .blackSquare,
            action: UIAction { _ in }
        )
        continueButton.configurationModel.leftIcon = IconToken(systemName: "arrow.right")

        let dangerButton = MalevichUIKit.Button(
            "Delete",
            size: .medium,
            variant: .destructive,
            theme: .blackSquare
        )

        let disabledButton = MalevichUIKit.Button(
            "Disabled",
            size: .small,
            variant: .secondary,
            theme: .whiteOnWhite
        )
        disabledButton.configurationModel.isEnabled = false

        let loadingButton = MalevichUIKit.Button(
            "Loading",
            size: .medium,
            variant: .ghost,
            theme: .suprematist
        )
        loadingButton.configurationModel.isLoading = true

        let stack = UIStackView(arrangedSubviews: [titleLabel, continueButton, dangerButton, disabledButton, loadingButton])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false

        square.addSubview(stack)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        continueButton.translatesAutoresizingMaskIntoConstraints = false
        dangerButton.translatesAutoresizingMaskIntoConstraints = false
        disabledButton.translatesAutoresizingMaskIntoConstraints = false
        loadingButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            square.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8),
            square.heightAnchor.constraint(equalTo: square.widthAnchor),
            square.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            square.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            stack.leadingAnchor.constraint(equalTo: square.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: square.trailingAnchor, constant: -16),
            stack.centerYAnchor.constraint(equalTo: square.centerYAnchor),
            continueButton.heightAnchor.constraint(equalToConstant: 52),
            dangerButton.heightAnchor.constraint(equalToConstant: 44),
            disabledButton.heightAnchor.constraint(equalToConstant: 44),
            loadingButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
}
