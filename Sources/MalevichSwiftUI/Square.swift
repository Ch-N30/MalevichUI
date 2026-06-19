import MalevichCore
import SwiftUI

public struct Square<Content: View>: View {
    private let style: SquareStyle
    private let theme: Theme
    private let content: Content

    public init(
        _ style: SquareStyle = .square,
        theme: Theme = .blackSquare,
        @ViewBuilder content: () -> Content
    ) {
        self.style = style
        self.theme = theme
        self.content = content()
    }

    public var body: some View {
        content
            .padding(Spacing.large)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .aspectRatio(1, contentMode: .fit)
            .background(background)
            .overlay {
                Rectangle()
                    .stroke(Color(token: theme.border), lineWidth: 1)
            }
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .shadow(
                color: shadowColor,
                radius: shadowRadius,
                x: Shadows.elevated.x,
                y: Shadows.elevated.y
            )
    }

    @ViewBuilder
    private var background: some View {
        switch style {
        case .square:
            Color(token: theme.surface)
        case .elevated:
            Color(token: theme.surface)
        case .glass:
            if #available(iOS 26, *) {
                Color(token: theme.surface.withAlpha(0.72))
            } else {
                Color(token: theme.surface.withAlpha(0.92))
            }
        }
    }

    private var cornerRadius: Double {
        switch style {
        case .square:
            CornerRadius.square
        case .elevated, .glass:
            CornerRadius.medium
        }
    }

    private var shadowColor: Color {
        switch style {
        case .elevated:
            Color(token: Shadows.elevated.color).opacity(Shadows.elevated.opacity)
        case .square, .glass:
            Color.clear
        }
    }

    private var shadowRadius: Double {
        style == .elevated ? Shadows.elevated.radius : 0
    }
}
