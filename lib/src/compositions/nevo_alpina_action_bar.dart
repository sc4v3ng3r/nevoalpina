import 'package:flutter/widgets.dart';

import '../components/nevo_alpina_button.dart';
import '../components/nevo_alpina_status_indicator.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';

/// Trailing actions that wrap in reading order as space decreases.
final class NevoAlpinaActionBar extends StatelessWidget {
  /// Places [feedback] before [secondaryAction] and [primaryAction].
  ///
  /// Supply the buttons with their callbacks and loading labels to control
  /// availability independently of the feedback shown.
  const NevoAlpinaActionBar({
    super.key,
    required this.primaryAction,
    this.secondaryAction,
    this.feedback,
    this.overrides,
  });

  /// Main action at the end of the bar and its traversal order.
  final NevoAlpinaButton primaryAction;

  /// Optional supporting action placed before the main action.
  final NevoAlpinaButton? secondaryAction;

  /// Optional passive status describing the operation.
  final NevoAlpinaStatusIndicator? feedback;

  /// Theme changes local to the bar and its contents.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  Widget build(BuildContext context) {
    final metrics = NevoAlpinaTheme.of(context, overrides: overrides).metrics;
    return NevoAlpinaTheme.region(
      overrides: overrides,
      child: FocusTraversalGroup(
        policy: WidgetOrderTraversalPolicy(),
        child: Align(
          alignment: AlignmentDirectional.centerEnd,
          heightFactor: 1,
          child: Wrap(
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: metrics[NevoAlpinaMetric.spacingGroup],
            runSpacing: metrics[NevoAlpinaMetric.spacingCompact],
            children: [
              ?feedback,
              if (secondaryAction != null)
                KeyedSubtree(
                  key: const ValueKey('secondary'),
                  child: secondaryAction!,
                ),
              KeyedSubtree(
                key: const ValueKey('primary'),
                child: primaryAction,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
