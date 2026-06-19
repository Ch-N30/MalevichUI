#if canImport(UIKit)
import MalevichCore
import UIKit

extension UIColor {
    convenience init(token: ColorToken) {
        self.init(
            red: CGFloat(token.red),
            green: CGFloat(token.green),
            blue: CGFloat(token.blue),
            alpha: CGFloat(token.alpha)
        )
    }
}

extension UIFont.Weight {
    init(_ weight: FontWeight) {
        switch weight {
        case .regular:
            self = .regular
        case .medium:
            self = .medium
        case .semibold:
            self = .semibold
        case .bold:
            self = .bold
        }
    }
}
#endif
