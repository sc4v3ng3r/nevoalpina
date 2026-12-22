import 'package:flutter/widgets.dart';

import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';

/// A passive preview that preserves the opacity of its prepared content.
final class NevoAlpinaContentPreview extends StatelessWidget {
  /// Creates a preview. Invalid [backgroundOpacity] throws [ArgumentError].
  NevoAlpinaContentPreview({
    super.key,
    required this.backgroundColor,
    required this.backgroundOpacity,
    required this.child,
    this.overrides,
  }) {
    if (!backgroundOpacity.isFinite ||
        backgroundOpacity < 0 ||
        backgroundOpacity > 1) {
      throw ArgumentError.value(
        backgroundOpacity,
        'backgroundOpacity',
        'Expected a finite opacity between zero and one.',
      );
    }
  }

  /// Paint behind [child], including any intrinsic transparency.
  final Color backgroundColor;

  /// Multiplier from zero to one for the background alpha only.
  final double backgroundOpacity;

  /// Prepared content, readable without receiving focus or pointer actions.
  final Widget child;

  /// Theme adjustments available to the supplied content.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ExcludeFocus(
        child: ColoredBox(
          color: backgroundColor.withValues(
            alpha: backgroundColor.a * backgroundOpacity,
          ),
          child: NevoAlpinaTheme.region(overrides: overrides, child: child),
        ),
      ),
    );
  }
}
