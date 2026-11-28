import 'package:material_ui/material_ui.dart';

/// Number helpers used by all percentage widgets
extension NumExtensions on num {
  /// Whether the number has no fractional part
  bool get isInt => (this % 1) == 0;

  /// Integer text for whole numbers, two decimals otherwise
  String get formatted => isInt ? toInt().toString() : toStringAsFixed(2);

  /// Formats this value using the precision of [target]
  /// (integers if the target is whole, two decimals otherwise)
  String formatAgainst(num target) =>
      target.isInt ? toInt().toString() : toStringAsFixed(2);
}

/// String helpers used by all percentage widgets
extension PercentageTextExtensions on String {
  /// Appends a `%` symbol when [show] is true, otherwise returns the text
  /// unchanged. Keeps the symbol logic in one place for all five widgets.
  String withPercentageSymbol(bool show) => show ? '$this%' : this;
}

/// Theme-based default colors shared by all percentage widgets.
/// Used only when the app doesn't pass its own color.
extension PercentageThemeDefaults on BuildContext {
  ColorScheme get _colors => Theme.of(this).colorScheme;

  /// Default fill color: the app's primary color
  Color get defaultPercentageColor => _colors.primary;

  /// Default ring color: onSurface at alpha 31 (same alpha as black12),
  /// so it's near-black in light mode and near-white in dark mode
  Color get defaultRingColor => _colors.onSurface.withAlpha(31);

  /// Default linear track color: onSurface at alpha 66 (same as black26)
  Color get defaultTrackColor => _colors.onSurface.withAlpha(66);
}
