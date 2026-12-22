import 'package:flutter/widgets.dart';

import '../components/nevo_alpina_status_indicator.dart';
import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_effects.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';

/// A rounded surface that separates related controls and supporting actions.
final class NevoAlpinaControlGroup extends StatelessWidget {
  /// Arranges [children] in the supplied order, followed by [status] and
  /// [actions] when provided. Rows grow vertically to accommodate content.
  const NevoAlpinaControlGroup({
    super.key,
    this.label,
    required this.children,
    this.status,
    this.actions,
    this.padding,
    this.rowSpacing,
    this.dividerColor,
    this.overrides,
  });

  /// Optional heading preceding the rows.
  final String? label;

  /// Caller-provided controls or responsive rows in reading order.
  final List<Widget> children;

  /// Optional status for the whole group.
  final NevoAlpinaStatusIndicator? status;

  /// Optional trailing controls, typically a Névoa alpina action bar.
  final Widget? actions;

  /// Insets for the rows and the dividers. Defaults to the group spacing.
  final EdgeInsetsGeometry? padding;

  /// Spacing between rows and separators. Defaults to the control spacing.
  final double? rowSpacing;

  /// Optional color for inner separators, independent of the group border.
  final Color? dividerColor;

  /// Theme changes inherited by the surface and all its children.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: overrides);
    final preferences = NevoAlpinaTheme.accessibilityOf(context);
    final colors = theme.colors;
    final metrics = theme.metrics;
    final surface = colors[NevoAlpinaColorRole.surfaceGroup];
    final opacity = preferences.reduceTransparency || preferences.highContrast
        ? 1.0
        : surface.a * theme.effects.opacity(NevoAlpinaOpacityRole.group);
    final divider = ColoredBox(
      color: dividerColor ?? colors[NevoAlpinaColorRole.borderDivider],
      child: SizedBox(height: metrics[NevoAlpinaMetric.borderHairline]),
    );
    return NevoAlpinaTheme.region(
      overrides: overrides,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: surface.withValues(alpha: opacity),
          borderRadius: BorderRadius.circular(
            metrics[NevoAlpinaMetric.radiusGroup],
          ),
          border: Border.all(
            color:
                colors[preferences.highContrast
                    ? NevoAlpinaColorRole.borderControl
                    : NevoAlpinaColorRole.borderDivider],
            width: metrics[NevoAlpinaMetric.borderHairline],
          ),
        ),
        child: Padding(
          padding:
              padding ?? EdgeInsets.all(metrics[NevoAlpinaMetric.spacingGroup]),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: rowSpacing ?? metrics[NevoAlpinaMetric.spacingControl],
            children: [
              if (label != null)
                Semantics(
                  header: true,
                  child: Text(
                    label!,
                    style: theme.typography[NevoAlpinaTextRole.heading]
                        .copyWith(
                          color: colors[NevoAlpinaColorRole.textPrimary],
                        ),
                  ),
                ),
              for (final (index, child) in children.indexed) ...[
                if (index > 0) divider,
                child,
              ],
              ?status,
              ?actions,
            ],
          ),
        ),
      ),
    );
  }
}
