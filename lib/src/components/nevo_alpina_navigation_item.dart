// Use the SDK's Material icon set without a separate UI package.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' show Icons;
import 'package:flutter/widgets.dart';

import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_effects.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';
import 'control_surface.dart';

/// A navigation action whose selection is independent of keyboard focus.
class NevoAlpinaNavigationItem extends StatelessWidget {
  /// Creates a destination with a caller-controlled selection.
  const NevoAlpinaNavigationItem({
    super.key,
    required this.label,
    required this.selected,
    required this.onPressed,
    this.icon,
    this.leading,
    this.showSelectionMark = true,
    this.focusNode,
    this.overrides,
  });

  /// Visible and accessible destination name.
  final String label;

  /// Whether this destination is selected.
  final bool selected;

  /// Requests navigation on activation. A null value disables the item.
  final VoidCallback? onPressed;

  /// Optional decorative symbol before the label.
  final IconData? icon;

  /// Optional decorative widget replacing [icon].
  final Widget? leading;

  /// Draws a trailing check on selected destinations when true.
  ///
  /// The selection highlight and accessible state are always retained.
  final bool showSelectionMark;

  /// Optional keyboard focus node owned by the caller.
  final FocusNode? focusNode;

  /// Visual changes applied only to this destination.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: overrides);
    final colors = theme.colors;
    final metrics = theme.metrics;
    final ink =
        colors[onPressed == null
            ? NevoAlpinaColorRole.textSecondary
            : selected
            ? NevoAlpinaColorRole.selectionText
            : NevoAlpinaColorRole.textPrimary];
    return ControlSurface(
      label: label,
      selected: selected,
      onPressed: onPressed,
      focusNode: focusNode,
      builder:
          (context, {required focused, required hovered, required pressed}) {
            final fill = switch ((pressed, hovered, selected)) {
              (true, _, _) => colors[NevoAlpinaColorRole.surfacePressed],
              (_, true, _) => colors[NevoAlpinaColorRole.surfaceHover],
              (_, _, true) => colors[NevoAlpinaColorRole.surfaceGroup],
              _ => null,
            };
            return DecoratedBox(
              decoration: BoxDecoration(
                color: fill,
                borderRadius: BorderRadius.circular(
                  metrics[NevoAlpinaMetric.radiusNavigation],
                ),
                border: focused
                    ? Border.all(
                        color: colors[NevoAlpinaColorRole.focusRing],
                        width: metrics[NevoAlpinaMetric.borderFocus],
                      )
                    : null,
                boxShadow: selected
                    ? [theme.effects.elevation(NevoAlpinaElevationRole.control)]
                    : null,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: metrics[NevoAlpinaMetric.sizeNavigation],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: metrics[NevoAlpinaMetric.spacingControl],
                    vertical: metrics[NevoAlpinaMetric.spacingMicro],
                  ),
                  child: Row(
                    spacing: leading == null
                        ? metrics[NevoAlpinaMetric.spacingCompact]
                        : 10,
                    children: [
                      if (leading != null)
                        ExcludeFocus(child: IgnorePointer(child: leading!))
                      else if (icon != null)
                        Icon(
                          icon,
                          color: ink,
                          size: metrics[NevoAlpinaMetric.sizeIcon],
                        ),
                      Expanded(
                        child: Text(
                          label,
                          style: theme.typography[NevoAlpinaTextRole.label]
                              .copyWith(color: ink),
                        ),
                      ),
                      if (selected && showSelectionMark)
                        Icon(
                          Icons.check,
                          color: ink,
                          size: metrics[NevoAlpinaMetric.sizeGlyph],
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
    );
  }
}
