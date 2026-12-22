import 'package:flutter/foundation.dart';
// The SDK-only module needs Flutter's platform font selection until a
// replacement for Typography is available outside the Material library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' show Typography;
import 'package:flutter/painting.dart';

/// A text role with the default size, line height and weight of the catalog.
enum NevoAlpinaTextRole {
  /// Large introductory text.
  display(32, 40, FontWeight.w700),

  /// Panel title.
  title(21, 26, FontWeight.w700),

  /// Heading for a group of controls.
  heading(16, 20, FontWeight.w600),

  /// Persistent control label.
  label(15, 20, FontWeight.w500),

  /// Action label.
  action(14, 20, FontWeight.w600),

  /// Regular content or a read-only value.
  body(14, 20, FontWeight.w400),

  /// Short status message.
  status(13, 18, FontWeight.w600),

  /// Supporting text or recovery guidance.
  help(13, 18, FontWeight.w400),

  /// Brief note.
  caption(12, 15, FontWeight.w400);

  const NevoAlpinaTextRole(this._size, this._lineHeight, this._weight);

  final double _size;
  final double _lineHeight;
  final FontWeight _weight;
}

/// The nine interface styles, resolved against the platform font defaults.
@immutable
final class NevoAlpinaTypography {
  const NevoAlpinaTypography._(
    this.fontFamily,
    this.fontFamilyFallback,
    this._styles,
  );

  /// Uses the font family and fallback order of the current or given [platform].
  factory NevoAlpinaTypography.platform({TargetPlatform? platform}) {
    final base = Typography.material2021(
      platform: platform ?? defaultTargetPlatform,
    ).black.bodyMedium!;
    final fallback = base.fontFamilyFallback;
    final fonts = fallback == null ? null : List<String>.unmodifiable(fallback);
    return NevoAlpinaTypography._(
      base.fontFamily,
      fonts,
      Map.unmodifiable({
        for (final role in NevoAlpinaTextRole.values)
          role: TextStyle(
            fontFamily: base.fontFamily,
            fontFamilyFallback: fonts,
            fontSize: role._size,
            height: role._lineHeight / role._size,
            fontWeight: role._weight,
            letterSpacing: 0,
          ),
      }),
    );
  }

  /// Shared font family, or null for the engine default.
  final String? fontFamily;

  /// Ordered alternatives when the family lacks a glyph.
  final List<String>? fontFamilyFallback;

  final Map<NevoAlpinaTextRole, TextStyle> _styles;

  /// Returns the effective style of [role] before ambient text scaling.
  TextStyle operator [](NevoAlpinaTextRole role) => _styles[role]!;

  /// Applies shared font changes first, then the supplied [styles] by role.
  ///
  /// Unspecified attributes are preserved even when a supplied style sets
  /// [TextStyle.inherit] to false. Pass an empty list to clear the fallback.
  NevoAlpinaTypography copyWith({
    String? fontFamily,
    List<String>? fontFamilyFallback,
    Map<NevoAlpinaTextRole, TextStyle> styles = const {},
  }) {
    if (fontFamily == null && fontFamilyFallback == null && styles.isEmpty) {
      return this;
    }
    final fallback = fontFamilyFallback == null
        ? null
        : List<String>.unmodifiable(fontFamilyFallback);
    final resolved = <NevoAlpinaTextRole, TextStyle>{};
    for (final role in NevoAlpinaTextRole.values) {
      final update = styles[role];
      resolved[role] = this[role]
          .copyWith(fontFamily: fontFamily, fontFamilyFallback: fallback)
          .merge(update?.copyWith(inherit: true));
    }
    return NevoAlpinaTypography._(
      fontFamily ?? this.fontFamily,
      fallback ?? this.fontFamilyFallback,
      Map.unmodifiable(resolved),
    );
  }
}
