// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "MalevichUI",
    platforms: [
        .iOS(.v16),
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "MalevichUI",
            targets: ["MalevichUI"]
        ),
        .executable(
            name: "malevichui-demo",
            targets: ["MalevichUIDemo"]
        ),
        .library(
            name: "MalevichCore",
            targets: ["MalevichCore"]
        ),
        .library(
            name: "MalevichUIKit",
            targets: ["MalevichUIKit"]
        ),
        .library(
            name: "MalevichSwiftUI",
            targets: ["MalevichSwiftUI"]
        )
    ],
    targets: [
        .target(
            name: "MalevichUI",
            dependencies: [
                "MalevichCore",
                "MalevichUIKit",
                "MalevichSwiftUI"
            ]
        ),
        .target(name: "MalevichCore"),
        .target(
            name: "MalevichUIKit",
            dependencies: ["MalevichCore"]
        ),
        .target(
            name: "MalevichSwiftUI",
            dependencies: ["MalevichCore"]
        ),
        .testTarget(
            name: "MalevichCoreTests",
            dependencies: ["MalevichCore"]
        ),
        .testTarget(
            name: "MalevichUIKitTests",
            dependencies: ["MalevichUIKit"]
        ),
        .testTarget(
            name: "MalevichSwiftUITests",
            dependencies: ["MalevichSwiftUI"]
        ),
        .executableTarget(
            name: "MalevichUIDemo",
            dependencies: ["MalevichUI"]
        )
    ]
)
