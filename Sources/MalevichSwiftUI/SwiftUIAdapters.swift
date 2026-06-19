import MalevichCore
import SwiftUI

public extension Color {
    init(token: ColorToken) {
        self.init(
            red: token.red,
            green: token.green,
            blue: token.blue,
            opacity: token.alpha
        )
    }
}

public extension Font.Weight {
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
