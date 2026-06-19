import SwiftUI
import MalevichUI

@main
struct MalevichUIDemo: App {
    var body: some Scene {
        WindowGroup {
            DemoRootView()
                .frame(minWidth: 640, minHeight: 520)
        }
    }
}

private struct DemoRootView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                SectionHeader("Buttons", theme: .blackSquare)

                Square(.elevated, theme: .blackSquare) {
                    VStack(spacing: 12) {
                        MalevichSwiftUI.Button("Primary small", size: .small, variant: .primary) {}
                        MalevichSwiftUI.Button("Primary medium", size: .medium, variant: .primary) {}
                        MalevichSwiftUI.Button(
                            "Primary large",
                            size: .large,
                            variant: .primary,
                            leftIcon: IconToken(systemName: "sparkles")
                        ) {}
                        MalevichSwiftUI.Button(
                            "Secondary",
                            size: .medium,
                            variant: .secondary
                        ) {}
                        MalevichSwiftUI.Button(
                            "Ghost",
                            size: .medium,
                            variant: .ghost,
                            rightIcon: IconToken(systemName: "arrow.right")
                        ) {}
                        MalevichSwiftUI.Button(
                            "Destructive",
                            size: .medium,
                            variant: .destructive
                        ) {}
                    }
                }

                SectionHeader("States", theme: .suprematist)

                Square(.glass, theme: .suprematist) {
                    VStack(spacing: 12) {
                        MalevichSwiftUI.Button(
                            "Disabled",
                            size: .medium,
                            variant: .primary,
                            isEnabled: false
                        ) {}

                        MalevichSwiftUI.Button(
                            "Loading",
                            size: .medium,
                            variant: .secondary,
                            isLoading: true
                        ) {}
                    }
                }
            }
            .padding(24)
        }
        .background(Color(token: Palette.white))
    }
}

private struct SectionHeader: View {
    let text: String
    let theme: Theme

    init(_ text: String, theme: Theme) {
        self.text = text
        self.theme = theme
    }

    var body: some View {
        Text(text)
            .font(.system(size: 22, weight: .semibold))
            .foregroundStyle(Color(token: theme.foreground))
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

