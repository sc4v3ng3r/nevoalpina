import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_effects.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';

/// Resolved colors, typography, metrics, and effects for Névoa alpina.
/// TODO: NevoAlpinaThemeData deve ser compatível com ThemeData do flutter.
/// TODO: deve possibilitar que o tema seja injetado em um MaterialAPp por exemplo, e
/// todos os seus fundamentos sejam proliferados para os componentes nativos do flutter.
/// E também para facilitar a definição de variações de fundamentos do NevoaAlpina e troca de tema
/// em tempo de execução nos aplicativos clientes..
@immutable
final class NevoAlpinaThemeData {
  const NevoAlpinaThemeData._({
    required this.colors,
    required this.typography,
    required this.metrics,
    required this.effects,
  });

  /// Creates the catalog light theme with the font defaults for [platform].
  ///
  /// If no platform is supplied, the Flutter target platform sets the font.
  factory NevoAlpinaThemeData.light({TargetPlatform? platform}) {
    return NevoAlpinaThemeData._(
      colors: const NevoAlpinaColors.light(),
      typography: NevoAlpinaTypography.platform(platform: platform),
      metrics: const NevoAlpinaMetrics.light(),
      effects: const NevoAlpinaEffects.light(),
    );
  }

  /// Effective colors by semantic role.
  final NevoAlpinaColors colors;

  /// Effective type scale with font family and fallback.
  final NevoAlpinaTypography typography;

  /// Effective spacing, control sizes, radii, and border widths.
  final NevoAlpinaMetrics metrics;

  /// Effective shadows and surface opacities.
  final NevoAlpinaEffects effects;

  /// Returns a theme that inherits each value omitted from [overrides].
  NevoAlpinaThemeData applyOverrides(NevoAlpinaThemeOverrides overrides) {
    return NevoAlpinaThemeData._(
      colors: colors.copyWith(overrides.colors),
      typography: typography.copyWith(
        fontFamily: overrides.fontFamily,
        fontFamilyFallback: overrides.fontFamilyFallback,
        styles: overrides.textStyles,
      ),
      metrics: metrics.copyWith(overrides.metrics),
      effects: effects.copyWith(
        elevations: overrides.elevations,
        opacities: overrides.opacities,
      ),
    );
  }
}

/// Partial changes to the visual roles of [NevoAlpinaThemeData].
///
/// Missing roles and typography attributes inherit their existing values.
@immutable
final class NevoAlpinaThemeOverrides {
  /// Creates overrides, taking a snapshot of the supplied collections.
  NevoAlpinaThemeOverrides({
    Map<NevoAlpinaColorRole, Color> colors = const {},
    Map<NevoAlpinaMetric, double> metrics = const {},
    Map<NevoAlpinaElevationRole, BoxShadow> elevations = const {},
    Map<NevoAlpinaOpacityRole, double> opacities = const {},
    this.fontFamily,
    List<String>? fontFamilyFallback,
    Map<NevoAlpinaTextRole, TextStyle> textStyles = const {},
  }) : colors = Map.unmodifiable(colors),
       metrics = Map.unmodifiable(metrics),
       elevations = Map.unmodifiable(elevations),
       opacities = Map.unmodifiable(opacities),
       fontFamilyFallback = fontFamilyFallback == null
           ? null
           : List.unmodifiable(fontFamilyFallback),
       textStyles = Map.unmodifiable(textStyles);

  /// Color replacements keyed by semantic role.
  final Map<NevoAlpinaColorRole, Color> colors;

  /// Spacing, size, radius, and border replacements keyed by metric.
  final Map<NevoAlpinaMetric, double> metrics;

  /// Shadow replacements keyed by elevation role.
  final Map<NevoAlpinaElevationRole, BoxShadow> elevations;

  /// Opacity replacements keyed by surface role.
  final Map<NevoAlpinaOpacityRole, double> opacities;

  /// A new shared type family, or null to inherit the existing family.
  final String? fontFamily;

  /// A new ordered fallback list, or null to inherit the existing list.
  final List<String>? fontFamilyFallback;

  /// Text style attributes to override for each supplied role.
  final Map<NevoAlpinaTextRole, TextStyle> textStyles;
}
