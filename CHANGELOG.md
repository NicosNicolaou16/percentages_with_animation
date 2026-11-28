## 1.2.0

Changes in default behavior (please read before upgrading):
- Migrated from the built-in `package:flutter/material.dart` to the standalone
  [`material_ui`](https://pub.dev/packages/material_ui) package
  (`material_ui: ^1.0.0`).
- Requires Flutter 3.44.0 or later and Dart 3.12.0 or later (was Flutter 3.10
  and Dart 3.0). Apps on older Flutter stay on 1.1.7 automatically.
- Apps that still use `package:flutter/material.dart` get the standard
  Material default colors instead of their theme colors. Colors passed
  explicitly are unchanged (see "About `material_ui`" in the README).
- Default colors now follow the app theme (light and dark mode) instead of
  hard-coded colors. Colors you pass explicitly are unchanged:
  - `CirclePercentage`, `CircularPercentage`, `LinearPercentage`:
    `percentageColor` defaults to the theme's primary color (was black).
  - `GradientCirclePercentage`: `bottomColor` defaults to the theme's primary
    color (was black) and `topColor` to the theme's surface color (was white).
  - `WavePercentage`: `waveColor` defaults to the theme's primary color
    (was green).
  - The background ring of all circle widgets defaults to a faint theme
    color (was black12 or white), and the `LinearPercentage` track to a
    slightly stronger one (was black26).
- `centerTextStyle` now defaults to the surrounding theme text style
  (was black).

Fixes and improvements:
- The `LinearPercentage` on-bar label now defaults to white or black,
  whichever contrasts with the bar (before, it was black on the default
  black bar).
- The widgets now update their default colors when the app switches between
  light and dark mode at runtime, including the `WavePercentage` wave color.
- The white background ring of `GradientCirclePercentage` and
  `WavePercentage` is now visible on light backgrounds too.

Documentation:
- README: documented the new theme-based default colors, the minimum
  Flutter and Dart versions, and the `material_ui` dependency.
- README: removed the `bottomColor` row from the `WavePercentage` table
  (that widget has no such parameter) and fixed a few typos.
- Updated the pub.dev topics.
- Migrated the example project to `material_ui`.

Migration:
- To keep the 1.1.7 look, pass the old values explicitly, e.g.
  `percentageColor: Colors.black`, `backgroundColor: Colors.black12`,
  `centerTextStyle: const TextStyle(color: Colors.black)`, and for
  `WavePercentage` `waveColor: Colors.green`.

## 1.1.7

What's new:
- Added `showPercentageSymbol` to all percentage widgets, to show a `%` symbol after the percentage value (optional, off by default).
- Fixed a crash in `WavePercentage` when `colorAnimationBegin` / `colorAnimationEnd` were set.
- Fixed `LinearPercentage` progress being overstated when the left/right labels are shown.
- Fixed `onCurrentValue` on `LinearPercentage` not firing unless the left label was shown.
- Fixed `onCurrentValue` firing endlessly after the animation finished, in all percentage widgets. It is now called after the frame and only when the value changes, so calling `setState` inside it is safe.
- Fixed the `CircularPercentage` arc not being centered on its background ring.
- Fixed decimal max values being truncated in the `LinearPercentage` labels (e.g. 99.5 showed as 99).
- `CirclePercentage` now fills from 12 o'clock, like `CircularPercentage`.
- `WavePercentage` now applies amplitude and color changes made after the first build, and accepts an amplitude of 0.
- The painters now repaint only when something visible changes.
- Added an assert for `maxPercentage > 0`.
- `onCurrentValue` is now typed as `ValueChanged<double>?` (was `Function(double)?`). Existing callbacks keep working.
- Corrected the minimum Flutter version to 3.10.0.
- Updated and tested the example project with the latest Flutter SDK 3.47.7.

## 1.1.6

What's new:
- Complete UI refresh across the example project.
- Updated and tested the example project with the latest Flutter SDK 3.44.8.
- Updated the Android Side for example project.
  - Set target SDK to 37.
  - Updated Gradle to latest version.
  - Updated Kotlin to latest version.
- Updated the README file.

## 1.1.5

What's new:
- Updated and tested the example project with the latest Flutter SDK 3.41.5.
- Removed warnings and unnecessary code.
- Updated the Android Side for example project.
  - Updated Gradle to latest version.
  - Updated Kotlin to latest version.
- Updated the README file.

## 1.1.4

What's new:
- Updated and tested the example project with the latest Flutter SDK 3.35.7.
- Removed warnings and unnecessary code.
- Updated the Android Side for example project.
  - Updated Kotlin to latest version.
  - Updated NDK to latest version.
  - Updated CMake to latest version.
- Updated the README file.

## 1.1.3

What's new:
- Updated and tested the example project with the latest Flutter SDK 3.35.5.
- Updated the Android Side for example project.
  - Updated Gradle to latest version.
  - Updated Kotlin to latest version.
  - Updated NDK to latest version.
  - Updated CMake to latest version.
  - Updated Target SDK to latest version.
  - Migrated Gradle files from Groovy to KTS.
- Updated the README file.

## 1.1.2

What's new:
- Updated and tested the example project with the latest Flutter SDK 3.35.1.
- Updated the Android Side for example project.
  - Updated Gradle to latest version.
  - Updated Kotlin to latest version.
  - Updated NDK to latest version.
  - Updated CMake to latest version.
  - Updated Target SDK to latest version.
- Updated the README file.

## 1.1.1

What's new:
- Updated and tested the example project with the latest Flutter SDK 3.32.2.
- Updated the Android Side.
  - Updated Gradle to latest version.
  - Updated Kotlin to latest version.
  - Updated NDK to latest version.
  - Updated CMake to latest version.

## 1.1.0

What's new:
- New Feature:
  - Added a new Wave Percentage with animation with various customizations.
- Updates:
  - Updated and tested the example project with the latest Flutter SDK 3.29.2.
  - Updated the Android Side.
    - Updated Gradle to latest version.
    - Updated Kotlin to latest version.
    - Updated CMake to latest version.
  - Updated/Fixed the README file and improve the documentation.

## 1.0.5

What's new:
- Updated the example project with the latest Flutter SDK 3.29.0 and tested.
- Updated the Android Side.
  - Updated Gradle to latest version.
  - Updated NDK and CMake to latest Versions.

## 1.0.4

What's new:
- Updated the example project with the latest Flutter SDK and tested.
- Updated the README file and improve the documentation.
- Updated the Android Side.
  - Updated Gradle to latest version.
  - Updated Kotlin to Version.

## 1.0.3

What's new:
- Updated the example project with the latest Flutter SDK and tested.
- Updated the README file and improve the documentation.
- Updated the Android Side.

## 1.0.2

What's new:
- Updated the example project with the latest Flutter SDK and tested.
- Updated the README file and improve the documentation.
- Updated the Android Side, updated NDK and updated Java version.
- Minor fixes.

## 1.0.1

What's new:
- Updated the example project with the latest Flutter SDK and tested.
- Updated the README file and improve the documentation.

## 1.0.0

What's new:
- Added a call back listener `onCurrentValue` for all percentages (Optional) and return the current percentage value (the value that return is with `value.toStringAsFixed(2)` and `double` type).
- Updated the Example project with the new Flutter SDK.
- Updated the README file and improve the documentation.

## 0.0.9

What's new:
- All the percentages show the decimal/double values on the percentage text.

## 0.0.8

What's new:
- Added new option for Circle, Circular and Gradient Circle Percentages for custom center text instead only the percentage -> `centerText`.
- Breaking Changes:
  - Changed the parameter for Circle, Circular and Gradient Circle Percentages from `textStyle` to `centerTextStyle` for the center text.
- Updated the documentation and README file.

## 0.0.7

What's new:
- Important change from the previous version - Breaking Changes:
  - Changed the name of the parameter for Linear Percentage from `showLabelOnPercentage` and `labelOnPercentageStyle` to `showPercentageOnPercentageView` and `percentageOnPercentageViewTextStyle`
- Minor fixes.

## 0.0.6+3

What's new:
- Added the option to show text label on the linear percentage.
- Added text style for the text label on the linear percentage.
- Updated the documentation.
- Fixed README file.

## 0.0.6+2

What's new:
- Added the option to show text label on the linear percentage.
- Added text style for the text label on the linear percentage.
- Updated the documentation.
- Fixed README file.

## 0.0.6+1

What's new:
- Added the option to show text label on the linear percentage.
- Added text style for the text label on the linear percentage.
- Updated the documentation.
- Fixed README file.

## 0.0.6

What's new:
- Added the option to show text label on the linear percentage.
- Added text style for the text label on the linear percentage.
- Updated the documentation.

## 0.0.5+3

What's new:
- Improved the documentation and add comments.
- Removed unused `strokeWidth` parameter from `CirclePercentage` widget.

## 0.0.5+2

* - Update README file

## 0.0.5+1

* - Update README file

## 0.0.5

* - Minor fixes

## 0.0.4

* - Minor fixes

## 0.0.3

* - Fix minimum Flutter version

## 0.0.2

* - Fix screenshots for example

## 0.0.1

* - Initial Release