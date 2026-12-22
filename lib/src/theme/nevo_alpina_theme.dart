import 'package:flutter/widgets.dart';

import 'nevo_alpina_accessibility_preferences.dart';
import 'nevo_alpina_theme_data.dart';

/// Provides a resolved Névoa alpina theme to a subtree.
///
/// Use [of] to read the visual roles and [accessibilityOf] to read the
/// combined preferences of the host and the platform.
final class NevoAlpinaTheme extends InheritedWidget {
  /// Supplies [data] to [child] with optional host accessibility preferences.
  const NevoAlpinaTheme({
    super.key,
    required this.data,
    this.accessibilityPreferences = const NevoAlpinaAccessibilityPreferences(),
    required super.child,
  });

  /// The resolved visual roles for this subtree.
  final NevoAlpinaThemeData data;

  /// Host requests that supplement the platform's accessibility settings.
  final NevoAlpinaAccessibilityPreferences accessibilityPreferences;

  /// Applies [overrides] to the nearest theme for [child] only.
  ///
  /// With no ancestor, the region starts from [NevoAlpinaThemeData.light].
  /// Keep the region mounted and clear [overrides] to restore inherited values
  /// without replacing descendants or losing their interaction state.
  static Widget region({
    Key? key,
    NevoAlpinaThemeOverrides? overrides,
    required Widget child,
  }) {
    return Builder(
      key: key,
      builder: (context) {
        final parent = context
            .dependOnInheritedWidgetOfExactType<NevoAlpinaTheme>();
        return NevoAlpinaTheme(
          data: _resolve(parent, overrides),
          accessibilityPreferences:
              parent?.accessibilityPreferences ??
              const NevoAlpinaAccessibilityPreferences(),
          child: child,
        );
      },
    );
  }

  /// Reads the nearest theme, defaulting to [NevoAlpinaThemeData.light].
  ///
  /// Optional [overrides] affect only the returned instance.
  static NevoAlpinaThemeData of(
    BuildContext context, {
    NevoAlpinaThemeOverrides? overrides,
  }) {
    final scope = context.dependOnInheritedWidgetOfExactType<NevoAlpinaTheme>();
    return _resolve(scope, overrides);
  }

  static NevoAlpinaThemeData _resolve(
    NevoAlpinaTheme? scope,
    NevoAlpinaThemeOverrides? overrides,
  ) {
    final base = scope?.data ?? NevoAlpinaThemeData.light();
    return overrides == null ? base : base.applyOverrides(overrides);
  }

  /// Reads active accessibility requests from the nearest scope and [MediaQuery].
  static NevoAlpinaAccessibilityPreferences accessibilityOf(
    BuildContext context,
  ) {
    final scope = context.dependOnInheritedWidgetOfExactType<NevoAlpinaTheme>();
    return NevoAlpinaAccessibilityPreferences.fromContext(
      context,
      host:
          scope?.accessibilityPreferences ??
          const NevoAlpinaAccessibilityPreferences(),
    );
  }

  /// Notifies dependent widgets when the theme or host preferences change.
  @override
  bool updateShouldNotify(NevoAlpinaTheme oldWidget) =>
      oldWidget.data != data ||
      oldWidget.accessibilityPreferences != accessibilityPreferences;
}
