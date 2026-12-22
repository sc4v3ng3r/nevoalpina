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
    this.inline = false,
    this.labelWidth = 144,
    this.valueWidth = 76,
    this.activeTrackGradient,
    this.disabledReason,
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

  /// Places the label, slider, and value in a row when space permits.
  final bool inline;

  /// Width reserved for the label and guidance in the inline row.
  final double labelWidth;

  /// Width reserved for the value in the inline row.
  final double valueWidth;

  /// Optional gradient for the active track of the inline variant.
  ///
  /// High contrast, pointer interaction, and disabling use solid colors.
  final LinearGradient? activeTrackGradient;

  /// Optional guidance shown under the label when the inline range is blocked.
  final String? disabledReason;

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
    final inline = widget.inline;
    final style = SliderThemeData(
      activeTrackColor: active,
      inactiveTrackColor: inline && !highContrast
          ? colors[NevoAlpinaColorRole.borderDivider]
          : inactive,
      disabledActiveTrackColor: inline && !highContrast
          ? const Color(0xFFA9B4C4)
          : inactive,
      disabledInactiveTrackColor: inline && !highContrast
          ? colors[NevoAlpinaColorRole.borderDivider]
          : inactive,
      thumbColor: thumb,
      disabledThumbColor: inline && !highContrast
          ? const Color(0xFFEFF1F5)
          : colors[NevoAlpinaColorRole.surfaceDisabled],
      trackHeight: inline ? 6 : metrics[NevoAlpinaMetric.spacingMicro],
      trackShape: inline
          ? _InlineSliderTrack(
              highContrast || _hovered || _pressed
                  ? null
                  : widget.activeTrackGradient,
            )
          : const RoundedRectSliderTrackShape(),
      thumbShape: _OutlinedThumb(
        radius: inline ? 10 : metrics[NevoAlpinaMetric.sizeGlyph] / 2,
        width: inline && !highContrast
            ? metrics[NevoAlpinaMetric.borderHairline]
            : ring,
        color: enabled ? active : inactive,
        restOutline: inline && !highContrast && !_hovered && !_pressed
            ? const Color(0xFF607997)
            : null,
        disabledOutline: inline && !highContrast
            ? const Color(0xFFBBC5D2)
            : null,
      ),
      overlayShape: SliderComponentShape.noOverlay,
      tickMarkShape: SliderTickMarkShape.noTickMark,
      showValueIndicator: ShowValueIndicator.never,
    );
    final textColor =
        colors[inline && !enabled
            ? NevoAlpinaColorRole.textSecondary
            : NevoAlpinaColorRole.textPrimary];
    final label = Text(
      widget.label,
      style: theme.typography[NevoAlpinaTextRole.label].copyWith(
        color: textColor,
      ),
    );
    final value = Text(
      _formatted(_value),
      textAlign: inline ? TextAlign.center : null,
      style: theme.typography[NevoAlpinaTextRole.body].copyWith(
        color: inline && enabled && !highContrast
            ? const Color(0xFF24354B)
            : textColor,
        fontWeight: inline ? FontWeight.w500 : null,
      ),
    );
    final track = MouseRegion(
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
            child: Material(
              type: MaterialType.transparency,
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
                  padding: inline
                      ? const EdgeInsetsDirectional.only(end: 18)
                      : EdgeInsets.symmetric(
                          horizontal: metrics[NevoAlpinaMetric.spacingControl],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (!inline) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExcludeSemantics(
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: metrics[NevoAlpinaMetric.spacingCompact],
              children: [label, value],
            ),
          ),
          track,
        ],
      );
    }

    final inset = metrics[NevoAlpinaMetric.spacingGroup];
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal =
            constraints.hasBoundedWidth &&
            constraints.maxWidth >=
                widget.labelWidth + widget.valueWidth + 2 * inset + 96;
        return Flex(
          direction: horizontal ? Axis.horizontal : Axis.vertical,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: horizontal
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.stretch,
          spacing: horizontal ? inset : metrics[NevoAlpinaMetric.spacingMicro],
          children: [
            SizedBox(
              width: horizontal ? widget.labelWidth : null,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ExcludeSemantics(child: label),
                  if (!enabled && widget.disabledReason != null)
                    Text(
                      widget.disabledReason!,
                      style: theme.typography[NevoAlpinaTextRole.help].copyWith(
                        color: colors[NevoAlpinaColorRole.textSecondary],
                      ),
                    ),
                ],
              ),
            ),
            Flexible(
              flex: horizontal ? 1 : 0,
              fit: FlexFit.tight,
              child: track,
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: ExcludeSemantics(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: highContrast
                        ? colors[NevoAlpinaColorRole.surfaceGroup]
                        : enabled
                        ? const Color(0xFFF1F4F9)
                        : const Color(0xFFF4F5F7),
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(
                      color: highContrast ? inactive : const Color(0x1F273C55),
                      width: metrics[NevoAlpinaMetric.borderHairline],
                    ),
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minWidth: horizontal ? widget.valueWidth : 0,
                      maxWidth: horizontal
                          ? widget.valueWidth
                          : constraints.maxWidth,
                      minHeight: 27,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: metrics[NevoAlpinaMetric.spacingMicro],
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        widthFactor: 1,
                        heightFactor: 1,
                        child: value,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// Keep the white thumb distinguishable from the surrounding light surface.
final class _OutlinedThumb extends SliderComponentShape {
  const _OutlinedThumb({
    required this.radius,
    required this.width,
    required this.color,
    this.restOutline,
    this.disabledOutline,
  });

  final double radius;
  final double width;
  final Color color;
  final Color? restOutline;
  final Color? disabledOutline;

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
    final outline = Color.lerp(
      disabledOutline ?? color,
      restOutline ?? color,
      enableAnimation.value,
    )!;
    context.canvas
      ..drawCircle(center, radius, Paint()..color = outline)
      ..drawCircle(
        center,
        (radius - width).clamp(0.0, radius),
        Paint()..color = fill,
      );
  }
}

/// A single rounded track with equal thickness across its two segments.
final class _InlineSliderTrack extends RoundedRectSliderTrackShape {
  const _InlineSliderTrack(this.gradient);

  final LinearGradient? gradient;

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isDiscrete = false,
    bool isEnabled = false,
    double additionalActiveTrackHeight = 2,
  }) {
    final bounds = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );
    if (bounds.isEmpty) return;
    final radius = Radius.circular(bounds.height / 2);
    final inactive = Color.lerp(
      sliderTheme.disabledInactiveTrackColor,
      sliderTheme.inactiveTrackColor,
      enableAnimation.value,
    )!;
    final active = Color.lerp(
      sliderTheme.disabledActiveTrackColor,
      sliderTheme.activeTrackColor,
      enableAnimation.value,
    )!;
    final leading = textDirection == TextDirection.ltr;
    final boundary = thumbCenter.dx + (leading ? radius.x : -radius.x);
    final center = boundary.clamp(bounds.left, bounds.right);
    final activeBounds = Rect.fromLTRB(
      leading ? bounds.left : center,
      bounds.top,
      leading ? center : bounds.right,
      bounds.bottom,
    );

    context.canvas.drawRRect(
      RRect.fromRectAndRadius(bounds, radius),
      Paint()..color = inactive,
    );
    if (!activeBounds.isEmpty) {
      final activePaint = Paint()..color = active;
      if (isEnabled && gradient != null) {
        activePaint.shader = gradient!.createShader(
          activeBounds,
          textDirection: textDirection,
        );
      }
      context.canvas.drawRRect(
        RRect.fromRectAndRadius(activeBounds, radius),
        activePaint,
      );
    }
  }
}
