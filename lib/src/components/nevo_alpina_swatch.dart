import 'dart:math' as math;

// Use SDK icons and tooltip without an external Material dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';
import 'nevo_alpina_icon.dart';
import 'control_surface.dart';

/// A named color choice with separate focus and selection marks.
final class NevoAlpinaSwatch extends StatefulWidget {
  /// Creates a color target that toggles its selection when activated.
  const NevoAlpinaSwatch({
    super.key,
    required this.label,
    required this.selected,
    this.onChanged,
    this.onPressed,
    this.color,
    this.focusNode,
    this.overrides,
  });

  /// Accessible name and tooltip of this choice.
  final String label;

  /// Optional fill. Null denotes no color, distinct from transparent paint.
  final Color? color;

  /// Initial selection. Supplying a different value synchronizes the swatch.
  final bool selected;

  /// Receives the new selection. If both callbacks are null, activation is disabled.
  final ValueChanged<bool>? onChanged;

  /// Reports activation to callers using the original callback.
  final VoidCallback? onPressed;

  /// Optional keyboard focus node owned by the caller.
  final FocusNode? focusNode;

  /// Instance adjustments applied over the nearest theme.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  State<NevoAlpinaSwatch> createState() => _NevoAlpinaSwatchState();
}

final class _NevoAlpinaSwatchState extends State<NevoAlpinaSwatch> {
  late bool _selected = widget.selected;

  @override
  void didUpdateWidget(NevoAlpinaSwatch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      _selected = widget.selected;
    }
  }

  void _toggle() {
    final next = !_selected;
    setState(() => _selected = next);
    widget.onChanged?.call(next);
    widget.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: widget.overrides);
    return Tooltip(
      message: widget.label,
      excludeFromSemantics: true,
      child: ControlSurface(
        label: widget.label,
        selected: _selected,
        onPressed: widget.onChanged != null || widget.onPressed != null
            ? _toggle
            : null,
        focusNode: widget.focusNode,
        builder:
            (context, {required focused, required hovered, required pressed}) {
              return NevoAlpinaSwatchFace(
                theme: theme,
                color: widget.color,
                selected: _selected,
                focused: focused,
                hovered: hovered,
                pressed: pressed,
              );
            },
      ),
    );
  }
}

/// Shared visual layer for an individual swatch and a palette radio.
final class NevoAlpinaSwatchFace extends StatelessWidget {
  const NevoAlpinaSwatchFace({
    super.key,
    required this.theme,
    required this.color,
    required this.selected,
    this.focused = false,
    this.hovered = false,
    this.pressed = false,
    this.inlineStyle = false,
  });

  final NevoAlpinaThemeData theme;
  final Color? color;
  final bool selected;
  final bool focused;
  final bool hovered;
  final bool pressed;

  /// Uses the inline palette’s lighter edge and neutral no-color symbol.
  final bool inlineStyle;

  @override
  Widget build(BuildContext context) {
    final metrics = theme.metrics;
    final colors = theme.colors;
    final highContrast = NevoAlpinaTheme.accessibilityOf(context).highContrast;
    final ring = metrics[NevoAlpinaMetric.borderFocus];
    final target = metrics[NevoAlpinaMetric.sizeTarget];
    final diameter = metrics[NevoAlpinaMetric.sizeSwatch];
    final glyph = metrics[NevoAlpinaMetric.sizeGlyph];
    final dark = colors[NevoAlpinaColorRole.textPrimary];
    final light = colors[NevoAlpinaColorRole.surfaceGroup];
    // Use the same backdrop for painting and contrast even during hover.
    final background = Color.alphaBlend(color ?? light, light);
    final luminance = background.computeLuminance();
    final absenceInk = highContrast ? dark : const Color(0xFF69778B);
    final edge = highContrast
        ? dark
        : inlineStyle
        ? (color == null || luminance >= 0.95
              ? absenceInk
              : dark.withValues(alpha: 0.13))
        : colors[NevoAlpinaColorRole.borderControl];
    // Black and white reach equal contrast at relative luminance 0.179.
    final mark = luminance > 0.179 ? Colors.black : Colors.white;

    final highlight = pressed
        ? colors[NevoAlpinaColorRole.surfacePressed]
        : hovered
        ? colors[NevoAlpinaColorRole.surfaceHover]
        : null;
    return SizedBox.square(
      dimension: target,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: highlight,
          border: focused
              ? Border.all(
                  color: dark,
                  width: ring,
                  strokeAlign: BorderSide.strokeAlignOutside,
                )
              : null,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (selected)
              SizedBox.square(
                dimension: inlineStyle ? target : target - ring,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colors[NevoAlpinaColorRole.actionPrimary],
                      width: ring,
                    ),
                  ),
                ),
              ),
            SizedBox.square(
              dimension: diameter,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: background,
                  border: Border.all(
                    color: edge,
                    width: metrics[NevoAlpinaMetric.borderHairline],
                  ),
                ),
              ),
            ),
            if (color == null && inlineStyle)
              Transform.rotate(
                angle: -math.pi / 4,
                child: ColoredBox(
                  color: absenceInk,
                  child: SizedBox(
                    width:
                        diameter - 2 * metrics[NevoAlpinaMetric.borderHairline],
                    height: metrics[NevoAlpinaMetric.borderHairline],
                  ),
                ),
              )
            else if (color == null)
              Icon(
                Icons.block,
                color: colors[NevoAlpinaColorRole.feedbackError],
                size: diameter,
              ),
            if (selected && color != null)
              inlineStyle
                  ? NevoAlpinaIcon(
                      NevoAlpinaGlyph.check,
                      color: mark,
                      size: glyph,
                    )
                  : Icon(Icons.check_rounded, color: mark, size: glyph),
            if (selected && color == null && !inlineStyle)
              PositionedDirectional(
                bottom: 0,
                end: 0,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: light,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check_rounded, color: dark, size: glyph),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
