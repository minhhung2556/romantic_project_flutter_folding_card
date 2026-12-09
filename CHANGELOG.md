## [2.0.0] - 09/12/2026

* **Breaking Changes**:
  * Requires Flutter 3.47.0 or newer and Dart 3.13.0 or newer.
  * Migrated from `package:flutter/material.dart` to the standalone [`material_ui`](https://pub.dev/packages/material_ui) package, following the [official migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui). Apps must depend on `material_ui` (it is pulled in transitively).
* **Improvements**:
  * Verified the folding animation with Flutter 3.50.1 (Dart 3.14.0).
  * Replaced removed `:` default values with `=`, `super.key`, and the deprecated `Matrix4.translate` with `translateByDouble`.
  * Added documentation comments for all public members.
  * Fixed the gap between a card and the next list item while folding, and the folding parts being drawn over the next item: the card now sizes itself to the folding cover instead of adding a temporary bottom padding.
  * `flutter analyze` reports no issues.
* **Tests**:
  * Added widget tests for `FoldingCard`, including one that keeps the folding parts inside the card bounds.
* **Example**:
  * Migrated to `material_ui` and simplified the example app.
  * Aligned the bundle id to `com.romanticdeveloper.example` on Android and iOS.
  * Upgraded the Android project (Gradle 9.5.0, Android Gradle Plugin 9.3.1, Kotlin 2.4.20) to build with Flutter 3.50.1.
  * Stopped tracking `pubspec.lock` files.
  * Uses public Unsplash images instead of bundled photos, and refreshed `demo.gif`.

## [1.1.0] - 25/05/2022

* Migrate to flutter 3.0.1.

## [1.0.0+1] - 03/09/2021

* Edit description.

## [1.0.0] - 30/08/2021

* First release version.
