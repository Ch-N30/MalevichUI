import SwiftUI
import MalevichUI

struct ButtonGalleryView: View {
    var body: some View {
        VStack(spacing: 16) {
            Square(.elevated, theme: .blackSquare) {
                VStack(spacing: 12) {
                    Button("Primary", size: .large, variant: .primary, leftIcon: .init(systemName: "sparkles")) {}
                    Button("Secondary", size: .medium, variant: .secondary) {}
                    Button("Ghost", size: .small, variant: .ghost, rightIcon: .init(systemName: "arrow.right")) {}
                    Button(
                        configuration: ButtonConfiguration(
                            title: "Loading",
                            size: .medium,
                            variant: .destructive,
                            isLoading: true
                        ),
                        theme: .suprematist
                    ) {}
                }
                .padding()
            }

            Square(.glass, theme: .whiteOnWhite) {
                Button("Disabled", size: .medium, variant: .primary, isEnabled: false) {}
            }
        }
        .padding()
    }
}

#if canImport(SwiftUI)
struct ButtonGalleryView_Previews: PreviewProvider {
    static var previews: some View {
        ButtonGalleryView()
            .previewLayout(.sizeThatFits)
    }
}
#endif
