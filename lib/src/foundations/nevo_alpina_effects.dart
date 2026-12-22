import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// A use of elevation in the Névoa alpina library.
enum NevoAlpinaElevationRole {
  /// Elevation of a raised control.
  control(
    BoxShadow(color: Color(0x290B1C3A), offset: Offset(0, 2), blurRadius: 4),
  ),

  /// Elevation of a dialog above its background.
  dialog(
    BoxShadow(color: Color(0x47192331), offset: Offset(0, 9), blurRadius: 24),
  ),

  /// Elevation of a floating menu.
  menu(
    BoxShadow(color: Color(0x520B1C3A), offset: Offset(0, 10), blurRadius: 24),
  );

  const NevoAlpinaElevationRole(this._lightValue);

  final BoxShadow _lightValue;
}

/// A background layer with a reference opacity.
enum NevoAlpinaOpacityRole {
  /// Opacity of a panel background.
  panel(0.97),

  /// Opacity of a group background.
  group(0.81);

  const NevoAlpinaOpacityRole(this._lightValue);

  final double _lightValue;
}

/// The effective shadows and background opacities of a Névoa alpina theme.
@immutable
final class NevoAlpinaEffects {
  /// Creates the default light effects.
  const NevoAlpinaEffects.light()
    : _elevations = const {},
      _opacities = const {};

  const NevoAlpinaEffects._(this._elevations, this._opacities);

  final Map<NevoAlpinaElevationRole, BoxShadow> _elevations;
  final Map<NevoAlpinaOpacityRole, double> _opacities;

  /// Returns the effective external shadow for [role].
  BoxShadow elevation(NevoAlpinaElevationRole role) =>
      _elevations[role] ?? role._lightValue;

  /// Returns the effective background opacity for [role].
  double opacity(NevoAlpinaOpacityRole role) =>
      _opacities[role] ?? role._lightValue;

  /// Applies [elevations] and [opacities] independently by role.
  NevoAlpinaEffects copyWith({
    Map<NevoAlpinaElevationRole, BoxShadow> elevations = const {},
    Map<NevoAlpinaOpacityRole, double> opacities = const {},
  }) {
    if (elevations.isEmpty && opacities.isEmpty) {
      return this;
    }
    return NevoAlpinaEffects._(
      Map.unmodifiable({..._elevations, ...elevations}),
      Map.unmodifiable({..._opacities, ...opacities}),
    );
  }
}
