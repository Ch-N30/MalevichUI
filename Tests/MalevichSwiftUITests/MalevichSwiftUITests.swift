import Testing
import MalevichCore
import MalevichSwiftUI

@Suite
struct MalevichSwiftUITests {
    @Test
    @MainActor
    func buttonCanBeConstructedFromConfiguration() {
        let configuration = ButtonConfiguration(
            title: "Continue",
            size: .large,
            variant: .primary,
            leftIcon: IconToken(systemName: "arrow.right")
        )

        let button = MalevichSwiftUI.Button(configuration: configuration) {}
        let mirror = Mirror(reflecting: button)

        #expect(mirror.children.contains { $0.label == "configuration" })
    }
}
