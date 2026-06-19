# MalevichUI

MalevichUI is a cross-framework design system for UIKit and SwiftUI, inspired by Suprematism and the work of Kazimir Malevich.

The library is intentionally strict: interfaces should be built from necessary elements, simple forms, shared tokens, and explicit visual rules.

## Philosophy

MalevichUI treats UI as composition inside a square surface. Components avoid decorative complexity and derive their final appearance from design tokens, theme, configuration, and state.

The package is designed for production use:

- platform-independent style logic lives in `MalevichCore`
- UIKit and SwiftUI components reuse the same resolvers
- platform modules do not duplicate color, size, or state rules
- iOS 26+ visual upgrades can be added behind availability checks without raising the iOS 16 deployment target

## Architecture

```text
MalevichUI
├── MalevichCore
│   ├── Design Tokens
│   ├── Theme / ThemeProvider
│   ├── Component Models
│   └── Style Resolvers
├── MalevichUIKit
│   └── UIKit components
├── MalevichSwiftUI
│   └── SwiftUI components
└── MalevichUI
    └── facade module for import MalevichUI
```

`MalevichCore` does not import UIKit or SwiftUI.

## Installation

Add the package through Swift Package Manager:

```swift
.package(url: "https://github.com/your-org/MalevichUI.git", from: "0.1.0")
```

Then add `MalevichUI` to your app target dependencies.

## UIKit Usage

```swift
import MalevichUI
import UIKit

let button = MalevichUIKit.Button(
    configuration: ButtonConfiguration(
        title: "Continue",
        size: .large,
        variant: .primary,
        leftIcon: IconToken(systemName: "arrow.right")
    ),
    theme: .blackSquare
)

button.addAction(
    UIAction { _ in
        // Handle tap.
    },
    for: .primaryActionTriggered
)
```

For a square surface:

```swift
let square = MalevichUIKit.Square(style: .elevated, theme: .suprematist)
```

### Примеры

Смотрите готовые примеры в папке [Examples](/Users/nikolaychunikhin/Desktop/swift/MalevichUI/Examples) для SwiftUI Preview и UIKit.

## SwiftUI Usage

```swift
import MalevichUI
import SwiftUI

Square(.elevated, theme: .blackSquare) {
    Button(
        "Continue",
        size: .large,
        variant: .primary,
        leftIcon: IconToken(systemName: "arrow.right")
    ) {
        // Handle tap.
    }
}
```

If SwiftUI's native `Button` is also in scope and the compiler cannot infer the type, qualify the component as `MalevichSwiftUI.Button`.

## Theming

MalevichUI ships with three initial themes:

```swift
Theme.blackSquare
Theme.whiteOnWhite
Theme.suprematist
```

The base palette is intentionally small:

```swift
Palette.black
Palette.white
Palette.red
Palette.blue
Palette.yellow
```

`ButtonStyleResolver` resolves a `ButtonResolvedStyle` from:

```text
ButtonConfiguration + Theme + ButtonState
```

UIKit and SwiftUI components consume the resolved style instead of owning styling rules.

## Roadmap

### v0.1

- Theme
- Palette
- Typography
- Square
- Button

### v0.2

- TextField
- Badge
- Chip

### v0.3

- Card
- EmptyState
- Loader

### v1.0

- UIKit
- SwiftUI parity
- Dynamic themes
- Liquid Glass support
- Documentation
- Snapshot tests

## Demo

Запустить демо можно локально через SwiftPM executable:

```bash
swift run malevichui-demo
```

Демо показывает:
- `Square` в вариантах `.square`, `.elevated`, `.glass`
- `Button` для всех размеров
- `Button` для всех вариантов
- Disabled и Loading состояния
