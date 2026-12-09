# Romantic Project - Flutter Folding Card

A Flutter package to create a romantic expandable card with a folding effect. The widget is standalone, so you can add it to any complex design.

![Demo](./demo.gif)

## Features

- **Folding animation:** the card folds out and in like a paper, driven by a single `foldOut` flag.
- **Bring your own widgets:** the expanded content, the cover and the cover background are any widgets you pass in.
- **Works in lists:** the animation state stays correct when the card is placed in a `ListView`.
- **Customizable:** curve, duration, folding height, shadow and an animation listener.

## Usage samples

The [example](https://pub.dev/packages/flutter_folding_card/example) shows the basic flow with a list of cards. The samples below cover options that the example does not show.

**Hide the shadow and listen to the animation**

```dart
FoldingCard(
  foldOut: foldOut,
  foldingShadowVisible: false,
  listener: (value, status) {
    debugPrint('folding $value, $status');
  },
  cover: const Text('Cover'),
  expandedCard: const Text('Expanded'),
  foldingHeight: 100,
  expandedHeight: 300,
)
```

**Use a custom shadow**

```dart
FoldingCard(
  foldOut: foldOut,
  foldingShadow: const BoxDecoration(
    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 40)],
  ),
  cover: const Text('Cover'),
  expandedCard: const Text('Expanded'),
  foldingHeight: 100,
  expandedHeight: 300,
)
```

## Customization

`FoldingCard`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `cover` | `Widget` | required | The widget on the front side of the folding part. |
| `expandedCard` | `Widget` | required | The widget revealed when the card is folded out. |
| `expandedHeight` | `double` | required | Height of the `expandedCard`. Must be at least `foldingHeight`. |
| `foldingHeight` | `double` | required | Height of each folding part, of the `cover` and of the `coverBackground`. |
| `coverBackground` | `Widget?` | `null` | The widget on the back side of the `cover` while it is folding. |
| `foldOut` | `bool` | `false` | Whether the card is folded out. Changing it runs the animation. |
| `curve` | `Curve` | `Curves.linear` | The curve of the overall animation. |
| `duration` | `Duration` | `1200 ms` | The duration of the overall animation. |
| `listener` | `Function(double value, AnimationStatus status)?` | `null` | Called on every animation tick. |
| `foldingShadow` | `BoxDecoration?` | `null` | A custom shadow behind the folding parts. `null` uses the default shadow. |
| `foldingShadowVisible` | `bool` | `true` | Whether the shadow is shown. |

## Development environment

```
Flutter 3.50.1 (channel stable), Dart 3.14.0
```

Requires Flutter >= 3.47.0. This package uses [`material_ui`](https://pub.dev/packages/material_ui) instead of `package:flutter/material.dart`. If your app still imports `package:flutter/material.dart`, see the [migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
