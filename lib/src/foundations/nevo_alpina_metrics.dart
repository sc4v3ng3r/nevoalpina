import 'package:flutter/foundation.dart';

/// A spacing, radius, size, or border measurement in logical pixels.
enum NevoAlpinaMetric {
  /// Gap between a value and its closest detail.
  spacingMicro(4),

  /// Gap between an icon and its label, or between related actions.
  spacingCompact(8),

  /// Inset inside a control.
  spacingControl(12),

  /// Inset inside a group of rows.
  spacingGroup(16),

  /// Separation between sections.
  spacingSection(24),

  /// Margin inside a wide panel.
  spacingPanel(32),

  /// Corner radius for fields, selectors, and boxes containing values.
  radiusField(8),

  /// Corner radius for a navigation highlight.
  radiusNavigation(12),

  /// Corner radius for a group of controls.
  radiusGroup(16),

  /// Corner radius for a dialog.
  radiusDialog(20),

  /// Radius for pill ends, bounded by the shortest dimension.
  radiusRound(9999),

  /// Size of an opening glyph or switch indicator.
  sizeGlyph(16),

  /// Height of the switch track.
  sizeSwitch(20),

  /// Diameter of a color swatch.
  sizeSwatch(22),

  /// Size of the slot reserved for an icon.
  sizeIcon(24),

  /// Size of a swatch's interactive area.
  sizeTarget(32),

  /// Reference height of a field or selector.
  sizeField(34),

  /// Reference height of a button.
  sizeAction(36),

  /// Reference height of a navigation item.
  sizeNavigation(42),

  /// Reference height of a single row.
  sizeRow(48),

  /// Width of a fine border or separator.
  borderHairline(1),

  /// Width of a visible keyboard focus ring.
  borderFocus(2);

  const NevoAlpinaMetric(this._lightValue);

  final double _lightValue;
}

/// The effective layout and shape measurements of a Névoa alpina theme.
@immutable
final class NevoAlpinaMetrics {
  /// Creates the default light measurements.
  const NevoAlpinaMetrics.light() : _overrides = const {};

  const NevoAlpinaMetrics._(this._overrides);

  final Map<NevoAlpinaMetric, double> _overrides;

  /// Returns the effective value of [metric] in logical pixels.
  double operator [](NevoAlpinaMetric metric) =>
      _overrides[metric] ?? metric._lightValue;

  /// Applies [overrides] while preserving all unspecified measurements.
  NevoAlpinaMetrics copyWith(Map<NevoAlpinaMetric, double> overrides) {
    if (overrides.isEmpty) {
      return this;
    }
    return NevoAlpinaMetrics._(Map.unmodifiable({..._overrides, ...overrides}));
  }
}
