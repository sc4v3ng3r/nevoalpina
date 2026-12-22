import 'package:flutter/widgets.dart';

import '../components/nevo_alpina_slider.dart';
import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';

/// A labeled adjustment with a formatted value and optional lock guidance.
final class NevoAlpinaSliderAdjustment extends StatelessWidget {
  /// Creates a locally managed range with the validation rules of [NevoAlpinaSlider].
  ///
  /// The value stays visible when [onChanged] is null or the limits are equal.
  const NevoAlpinaSliderAdjustment({
    super.key,
    required this.label,
    required this.min,
    required this.max,
    required this.value,
    required this.onChanged,
    this.divisions,
    this.unit = '',
    this.format,
    this.disabledReason,
    this.inline = false,
    this.labelWidth = 144,
    this.valueWidth = 76,
    this.activeTrackGradient,
    this.focusNode,
    this.overrides,
  });

  /// Visible and accessible name of the setting.
  final String label;

  /// Inclusive, finite lower limit.
  final double min;

  /// Inclusive, finite upper limit.
  final double max;

  /// Starting value within the range. A different supplied value synchronizes it.
  final double value;

  /// Receives local changes. Null prevents user adjustments.
  final ValueChanged<double>? onChanged;

  /// Optional positive count of equally spaced intervals.
  final int? divisions;

  /// Suffix including any desired spacing, appended after formatting.
  final String unit;

  /// Optional number formatter used for display and accessibility.
  final String Function(double)? format;

  /// Text explaining why the caller disabled the control or fixed the value.
  final String? disabledReason;

  /// Places the label, slider, and value in a row when space permits.
  final bool inline;

  /// Width reserved for the label and guidance in the inline row.
  final double labelWidth;

  /// Width reserved for the value in the inline row.
  final double valueWidth;

  /// Optional gradient for the active track in the inline variant.
  final LinearGradient? activeTrackGradient;

  /// Optional caller-owned focus node for the underlying slider.
  final FocusNode? focusNode;

  /// Appearance changes limited to the control and its supporting text.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: overrides);
    final blocked = onChanged == null || min == max;
    return NevoAlpinaTheme.region(
      overrides: overrides,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: theme.metrics[NevoAlpinaMetric.spacingMicro],
        children: [
          NevoAlpinaSlider(
            label: label,
            min: min,
            max: max,
            initialValue: value,
            divisions: divisions,
            format: format,
            unit: unit,
            inline: inline,
            labelWidth: labelWidth,
            valueWidth: valueWidth,
            activeTrackGradient: activeTrackGradient,
            disabledReason: inline ? disabledReason : null,
            onChanged: onChanged,
            focusNode: focusNode,
          ),
          if (!inline && blocked && disabledReason != null)
            Text(
              disabledReason!,
              style: theme.typography[NevoAlpinaTextRole.caption].copyWith(
                color: theme.colors[NevoAlpinaColorRole.textSecondary],
              ),
            ),
        ],
      ),
    );
  }
}
