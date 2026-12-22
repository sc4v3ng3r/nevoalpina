import 'package:flutter/widgets.dart';

/// Accessibility preferences used by Névoa alpina components.
///
/// The host can supply preferences independently of platform support.
@immutable
final class NevoAlpinaAccessibilityPreferences {
  /// Creates explicit host preferences. Each preference defaults to false.
  const NevoAlpinaAccessibilityPreferences({
    this.highContrast = false,
    this.reduceTransparency = false,
    this.reduceMotion = false,
  });

  /// Combines [host] preferences with the active [MediaQuery] signals.
  ///
  /// A request from either source takes effect. Reduced transparency comes
  /// from the host. Disabling animations also requests reduced motion.
  factory NevoAlpinaAccessibilityPreferences.fromContext(
    BuildContext context, {
    NevoAlpinaAccessibilityPreferences host =
        const NevoAlpinaAccessibilityPreferences(),
  }) {
    final platformHighContrast = MediaQuery.maybeHighContrastOf(context);
    final platformDisableAnimations = MediaQuery.maybeDisableAnimationsOf(
      context,
    );
    final platformReduceMotion = MediaQuery.maybeReduceMotionOf(context);
    return NevoAlpinaAccessibilityPreferences(
      highContrast: host.highContrast || platformHighContrast == true,
      reduceTransparency: host.reduceTransparency,
      reduceMotion:
          host.reduceMotion ||
          platformDisableAnimations == true ||
          platformReduceMotion == true,
    );
  }

  /// Whether the interface should increase contrast.
  final bool highContrast;

  /// Whether backgrounds should avoid transparency.
  final bool reduceTransparency;

  /// Whether motion effects should be reduced.
  final bool reduceMotion;
}
