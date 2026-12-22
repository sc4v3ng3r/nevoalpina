// Use the SDK slider for drag, keyboard and accessibility adjustments.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';

/// A numeric range with a visible, accessible formatted value.

/// TODO: O label pode ser opcional
final class NevoAlpinaSlider extends StatefulWidget {
  /// Creates a slider with finite ordered limits containing [initialValue].
  /// Supply exactly one of `initialValue` or the compatibility parameter `value`.
  ///
  /// Equal limits present a fixed value. Invalid bounds, values or division
  /// counts throw [ArgumentError].
  NevoAlpinaSlider({
    super.key,
    required this.label,
    required this.min,
    required this.max,
    double? initialValue,
    double? value,
    required this.onChanged,
    this.divisions,
    this.format,
    this.unit = '',
    this.focusNode,
    this.overrides,
  }) : initialValue = _startingValue(initialValue, value) {
    if (!min.isFinite || !max.isFinite || min > max) {
      throw ArgumentError('Slider bounds must be finite and ordered.');
    }
    if (!this.initialValue.isFinite ||
        this.initialValue < min ||
        this.initialValue > max) {
      throw ArgumentError.value(
        this.initialValue,
        'initialValue',
        'Expected a finite value in [$min, $max].',
      );
    }
    if (divisions != null && divisions! <= 0) {
      throw ArgumentError.value(
        divisions,
        'divisions',
        'Expected a positive count.',
      );
    }
  }

  /// Visible and accessible name for the range.
  final String label;

  /// Inclusive lower bound.
  final double min;

  /// Inclusive upper bound.
  final double max;

  static double _startingValue(double? initial, double? legacy) {
    if ((initial == null) == (legacy == null)) {
      throw ArgumentError('Supply exactly one of initialValue or value.');
    }
    return initial ?? legacy!;
  }

  /// Initial value. Supplying a different value synchronizes the slider.
  final double initialValue;

  /// The configured starting value. Use [initialValue] in new code.
  double get value => initialValue;

  /// Reports the displayed value after a user adjustment. Null disables adjustments.
  final ValueChanged<double>? onChanged;

  /// Number of equal intervals, or null for continuous adjustments.
  final int? divisions;

  /// Formats numbers for display and assistive technology before appending [unit].
  final String Function(double)? format;

  /// Suffix including any desired spacing, for example '%' or ' s'.
  final String unit;

  /// Optional keyboard focus node owned by the caller.
  final FocusNode? focusNode;

  /// Instance adjustments applied over the nearest theme.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  State<NevoAlpinaSlider> createState() => _NevoAlpinaSliderState();
}

final class _NevoAlpinaSliderState extends State<NevoAlpinaSlider> {
  late double _value = widget.initialValue;
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  @override
  void didUpdateWidget(NevoAlpinaSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _value = widget.initialValue;
    } else if (oldWidget.min != widget.min || oldWidget.max != widget.max) {
      _value = _value.clamp(widget.min, widget.max);
    }
    if (widget.onChanged == null || widget.min == widget.max) _pressed = false;
  }

  void _change(double value) {
    if (value == _value) return;
    setState(() => _value = value);
    widget.onChanged?.call(value);
  }

  String _formatted(double value) {
    final text =
        widget.format?.call(value) ??
        (value == value.truncateToDouble()
            ? value.toStringAsFixed(0)
            : value.toString());
    return '$text${widget.unit}';
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.min < widget.max && widget.onChanged != null;
    final theme = NevoAlpinaTheme.of(context, overrides: widget.overrides);
    final highContrast = NevoAlpinaTheme.accessibilityOf(context).highContrast;
    final colors = theme.colors;
    final metrics = theme.metrics;
    final ring = metrics[NevoAlpinaMetric.borderFocus];
    final inactive =
        colors[highContrast
            ? NevoAlpinaColorRole.textPrimary
            : NevoAlpinaColorRole.borderControl];
    final active =
        colors[_pressed
            ? NevoAlpinaColorRole.actionPressed
            : _hovered
            ? NevoAlpinaColorRole.actionHover
            : NevoAlpinaColorRole.actionPrimary];
    final thumb =
        colors[_pressed
            ? NevoAlpinaColorRole.surfacePressed
            : _hovered
            ? NevoAlpinaColorRole.surfaceHover
            : NevoAlpinaColorRole.surfaceGroup];
    final style = SliderThemeData(
      activeTrackColor: active,
      inactiveTrackColor: inactive,
      disabledActiveTrackColor: inactive,
      disabledInactiveTrackColor: inactive,
      thumbColor: thumb,
      disabledThumbColor: colors[NevoAlpinaColorRole.surfaceDisabled],
      trackHeight: metrics[NevoAlpinaMetric.spacingMicro],
      trackShape: const RoundedRectSliderTrackShape(),
      thumbShape: _OutlinedThumb(
        radius: metrics[NevoAlpinaMetric.sizeGlyph] / 2,
        width: ring,
        color: enabled ? active : inactive,
      ),
      overlayShape: SliderComponentShape.noOverlay,
      tickMarkShape: SliderTickMarkShape.noTickMark,
      showValueIndicator: ShowValueIndicator.never,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: metrics[NevoAlpinaMetric.spacingCompact],
            children: [
              Text(
                widget.label,
                style: theme.typography[NevoAlpinaTextRole.label].copyWith(
                  color: colors[NevoAlpinaColorRole.textPrimary],
                ),
              ),
              Text(
                _formatted(_value),
                style: theme.typography[NevoAlpinaTextRole.body].copyWith(
                  color: colors[NevoAlpinaColorRole.textPrimary],
                ),
              ),
            ],
          ),
        ),
        MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: Focus(
            canRequestFocus: false,
            includeSemantics: false,
            onFocusChange: (value) => setState(() => _focused = value),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  metrics[NevoAlpinaMetric.radiusField],
                ),
                border: enabled && _focused
                    ? Border.all(
                        color: colors[NevoAlpinaColorRole.focusRing],
                        width: ring,
                      )
                    : null,
              ),
              child: SizedBox(
                height: metrics[NevoAlpinaMetric.sizeTarget],
                child: SliderTheme(
                  data: style,
                  child: Slider(
                    focusNode: widget.focusNode,
                    label: widget.label,
                    semanticFormatterCallback: _formatted,
                    min: widget.min,
                    max: widget.max,
                    value: _value,
                    divisions: widget.divisions,
                    onChanged: enabled ? _change : null,
                    onChangeStart: (_) => setState(() => _pressed = true),
                    onChangeEnd: (_) => setState(() => _pressed = false),
                    padding: EdgeInsets.symmetric(
                      horizontal: metrics[NevoAlpinaMetric.spacingControl],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Keep the white thumb distinguishable from the surrounding light surface.
final class _OutlinedThumb extends SliderComponentShape {
  const _OutlinedThumb({
    required this.radius,
    required this.width,
    required this.color,
  });

  final double radius;
  final double width;
  final Color color;

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) =>
      Size.fromRadius(radius);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final fill = Color.lerp(
      sliderTheme.disabledThumbColor,
      sliderTheme.thumbColor,
      enableAnimation.value,
    )!;
    context.canvas
      ..drawCircle(center, radius, Paint()..color = color)
      ..drawCircle(
        center,
        (radius - width).clamp(0.0, radius),
        Paint()..color = fill,
      );
  }
}
