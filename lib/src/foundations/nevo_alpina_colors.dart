import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

const _white = Color(0xFFFFFFFF);
const _slate25 = Color(0xFFFBFCFE);
const _slate50 = Color(0xFFF6F8FC);
const _slate100 = Color(0xFFE9EDF3);
const _slate200 = Color(0xFFD6DBE4);
const _slate500 = Color(0xFF687385);
const _slate600 = Color(0xFF515D70);
const _slate900 = Color(0xFF192331);
const _blue50 = Color(0xFFE7EFFC);
const _blue100 = Color(0xFFE1E9F7);
const _blue500 = Color(0xFF075FD0);
const _blue600 = Color(0xFF0E56BA);
const _blue700 = Color(0xFF124EAA);
const _blue900 = Color(0xFF0B1C3A);
const _green50 = Color(0xFFE6F4EC);
const _green700 = Color(0xFF146437);
const _warningAmber = Color(0xFF8C5E08);
const _red50 = Color(0xFFFCE9E9);
const _red700 = Color(0xFF9C252D);

/// A semantic use of color in the Névoa alpina palette.
enum NevoAlpinaColorRole {
  /// The base surface of a panel.
  surfacePanel(_slate50),

  /// The surface beneath a group of controls.
  surfaceGroup(_white),

  /// The surface of an editable field or selector.
  surfaceField(_slate25),

  /// The surface of an unavailable control.
  surfaceDisabled(_slate100),

  /// The surface highlight under the pointer.
  surfaceHover(_blue50),

  /// The surface of a pressed or selected control.
  surfacePressed(_blue100),

  /// The depth color behind elevated surfaces.
  surfaceBackdrop(_blue900),

  /// The ink for labels and primary content.
  textPrimary(_slate900),

  /// The ink for help text and supporting content.
  textSecondary(_slate600),

  /// The ink on a filled action.
  textInverse(_white),

  /// The ink for functional icons without a status.
  iconDefault(_slate600),

  /// The decorative line separating rows.
  borderDivider(_slate200),

  /// The visible boundary of an interactive control.
  borderControl(_slate500),

  /// The fill of a primary action at rest.
  actionPrimary(_blue500),

  /// The fill of a primary action under the pointer.
  actionHover(_blue600),

  /// The fill of a primary action while pressed.
  actionPressed(_blue700),

  /// The external marker for keyboard focus.
  focusRing(_blue500),

  /// The ink for the selected option.
  selectionText(_blue700),

  /// The ink for a success label or symbol.
  feedbackSuccess(_green700),

  /// The ink for a warning label or symbol on a light surface.
  feedbackWarning(_warningAmber),

  /// The ink for an error label or symbol.
  feedbackError(_red700),

  /// The ink for information or progress.
  feedbackInfo(_blue700),

  /// The background of success feedback.
  feedbackSuccessBackground(_green50),

  /// The background of error feedback.
  feedbackErrorBackground(_red50);

  const NevoAlpinaColorRole(this._lightValue);

  final Color _lightValue;
}

/// The colors of an effective Névoa alpina palette.
@immutable
final class NevoAlpinaColors {
  /// Creates the default light palette.
  const NevoAlpinaColors.light() : _overrides = const {};

  const NevoAlpinaColors._(this._overrides);

  final Map<NevoAlpinaColorRole, Color> _overrides;

  /// Returns the effective color of [role].
  Color operator [](NevoAlpinaColorRole role) =>
      _overrides[role] ?? role._lightValue;

  /// Applies [overrides] by role while preserving every other color.
  NevoAlpinaColors copyWith(Map<NevoAlpinaColorRole, Color> overrides) {
    if (overrides.isEmpty) {
      return this;
    }
    return NevoAlpinaColors._(Map.unmodifiable({..._overrides, ...overrides}));
  }
}
