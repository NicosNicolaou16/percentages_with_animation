import 'package:material_ui/material_ui.dart';
import 'package:percentages_with_animation/src/custom_painter/gradient_circle_painter.dart';
import 'package:percentages_with_animation/src/extensions/extensions.dart';

/// The Gradient percentage class provide you a to draw a circle gradient percentage with different customizations
class GradientCirclePercentage extends StatefulWidget {
  /// This parameter is required and it's the current percentage value, (currentPercentage <= maxPercentage & currentPercentage >= 0.0)
  final double currentPercentage;

  /// This parameter is required and it's the maximum percentage value, (maxPercentage >= currentPercentage)
  final double maxPercentage;

  /// This parameter is the circle size for the percentage with default size 100
  final double size;

  /// This parameter is the duration for the animation with default value 1000 ms
  final int duration;

  /// This parameter is the stroke width for the percentage gradient circle
  final double percentageStrokeWidth;

  /// This parameter is the stroke width for the background gradient circle
  final double backgroundStrokeWidth;

  /// The color at the bottom of the fill, defaults to the theme's primary
  final Color? bottomColor;

  /// The color the fill fades to, also used for the empty area above it.
  /// Defaults to the theme's surface color
  final Color? topColor;

  /// The ring color behind the percentage, defaults to the theme's onSurface
  /// color at about 12% opacity
  final Color? backgroundColor;

  /// This parameter is a custom center text with default value null (if it null then show the percentage value)
  final String? centerText;

  /// The text style for the center text, defaults to the theme's text style
  final TextStyle? centerTextStyle;

  /// Whether to show a `%` symbol after the percentage value, default value: false
  final bool showPercentageSymbol;

  /// This parameter is the call back to get the current percentage value during the animation (optional)
  final ValueChanged<double>? onCurrentValue;

  const GradientCirclePercentage({
    super.key,
    required this.currentPercentage,
    required this.maxPercentage,
    this.size = 100,
    this.duration = 1000,
    required this.percentageStrokeWidth,
    required this.backgroundStrokeWidth,
    this.bottomColor,
    this.topColor,
    this.backgroundColor,
    this.centerText,
    this.centerTextStyle,
    this.showPercentageSymbol = false,
    this.onCurrentValue,
  })  : assert(maxPercentage > 0),
        assert(currentPercentage <= maxPercentage),
        assert(currentPercentage >= 0),
        assert(duration >= 0);

  @override
  State<GradientCirclePercentage> createState() =>
      _GradientCirclePercentageState();
}

class _GradientCirclePercentageState extends State<GradientCirclePercentage> {
  /// Last value sent to onCurrentValue, used to skip duplicates
  double? _lastReported;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bottomColor = widget.bottomColor ?? colors.primary;
    final topColor = widget.topColor ?? colors.surface;
    final backgroundColor = widget.backgroundColor ?? context.defaultRingColor;
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: widget.duration),
      curve: Curves.easeIn,
      tween: Tween<double>(
        begin: 0,
        end: widget.currentPercentage / widget.maxPercentage,
      ),
      builder: (context, value, _) {
        double valueToShowOnText = value * widget.maxPercentage;
        final current = (valueToShowOnText * 100).roundToDouble() / 100;

        if (current != _lastReported) {
          _lastReported = current;

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              widget.onCurrentValue?.call(current);
            }
          });
        }
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.transparent,
            border: Border.all(
              width: widget.backgroundStrokeWidth,
              color: backgroundColor,
            ),
          ),
          child: CustomPaint(
            painter: GradientCirclePainter(
              currentPercentage: value,
              topColor: topColor,
              bottomColor: bottomColor,
            ),
            child: Center(
              child: Text(
                widget.centerText ??
                    valueToShowOnText
                        .formatAgainst(widget.currentPercentage)
                        .withPercentageSymbol(widget.showPercentageSymbol),
                style: widget.centerTextStyle,
              ),
            ),
          ),
        );
      },
    );
  }
}
