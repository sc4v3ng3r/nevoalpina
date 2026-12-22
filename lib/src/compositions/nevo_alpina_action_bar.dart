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
    this.passiveFeedback,
    this.distributed = false,
    this.overrides,
  }) : assert(feedback == null || passiveFeedback == null);

  /// Main action at the end of the bar and its traversal order.
  final NevoAlpinaButton primaryAction;

  /// Optional supporting action placed before the main action.
  final NevoAlpinaButton? secondaryAction;

  /// Optional passive status describing the operation.
  final NevoAlpinaStatusIndicator? feedback;

  /// Custom passive feedback, such as text in its own live region.
  final Widget? passiveFeedback;

  /// Places the secondary action at the start and the primary action at
  /// the end. On narrow surfaces the same controls stack in reading order.
  final bool distributed;

  /// Theme changes local to the bar and its contents.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  Widget build(BuildContext context) {
    final metrics = NevoAlpinaTheme.of(context, overrides: overrides).metrics;
    final status = passiveFeedback ?? feedback;
    final gap = metrics[NevoAlpinaMetric.spacingGroup];
    final rowGap = metrics[NevoAlpinaMetric.spacingCompact];
    return NevoAlpinaTheme.region(
      overrides: overrides,
      child: FocusTraversalGroup(
        policy: WidgetOrderTraversalPolicy(),
        child: distributed
            ? LayoutBuilder(
                builder: (context, constraints) {
                  final horizontal =
                      constraints.hasBoundedWidth &&
                      constraints.maxWidth >= 520;
                  return Flex(
                    direction: horizontal ? Axis.horizontal : Axis.vertical,
                    mainAxisSize: horizontal
                        ? MainAxisSize.max
                        : MainAxisSize.min,
                    crossAxisAlignment: horizontal
                        ? CrossAxisAlignment.center
                        : CrossAxisAlignment.stretch,
                    spacing: horizontal ? gap : rowGap,
                    children: [
                      if (secondaryAction != null)
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          widthFactor: 1,
                          child: secondaryAction!,
                        ),
                      Flexible(
                        flex: horizontal ? 1 : 0,
                        fit: FlexFit.tight,
                        child: Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: status,
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        widthFactor: 1,
                        child: primaryAction,
                      ),
                    ],
                  );
                },
              )
            : Align(
                alignment: AlignmentDirectional.centerEnd,
                heightFactor: 1,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: gap,
                  runSpacing: rowGap,
                  children: [
                    ?status,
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
