import Testing

#if canImport(UIKit)
import MalevichUIKit
#endif

@Suite
struct MalevichUIKitTests {
    @Test
    func buttonCanBeConstructedOnUIKitPlatforms() {
        #if canImport(UIKit)
        let button = Button("Continue", size: .large, variant: .primary)

        #expect(button.configurationModel.title == "Continue")
        #expect(button.configurationModel.size == .large)
        #expect(button.configurationModel.variant == .primary)
        #endif
    }
}
