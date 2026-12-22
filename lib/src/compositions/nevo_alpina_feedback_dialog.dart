import 'dart:ui' show SemanticsRole;

// Use the SDK dialog and barrier without a separate UI package.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../components/nevo_alpina_button.dart';
import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_effects.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_accessibility_preferences.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';

/// Anchors a controlled modal alert in the nearest overlay.
///
/// Keep this widget mounted while changing [open]. The alert inherits live
/// theme updates and returns focus after the overlay leaves the tree.
final class NevoAlpinaFeedbackDialog extends StatefulWidget {
  /// Creates a modal alert with one dismissal action.
  const NevoAlpinaFeedbackDialog({
    super.key,
    required this.open,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onClose,
    required this.child,
    this.guidance,
    this.triggerFocusNode,
    this.fallbackFocusNode,
    this.overrides,
  });

  /// Whether the caller wants the alert visible.
  final bool open;

  /// Accessible title of the alert.
  final String title;

  /// Explanation supplied by the caller.
  final String message;

  /// Optional next step displayed below the message.
  final String? guidance;

  /// Text of the initially focused dismissal action.
  final String actionLabel;

  /// Requests closure once per opening on Escape or activation.
  /// The caller closes the alert by setting [open] to false.
  final VoidCallback onClose;

  /// Caller-owned trigger to refocus when available.
  final FocusNode? triggerFocusNode;

  /// Caller-owned alternative when the trigger is absent or disabled.
  final FocusNode? fallbackFocusNode;

  /// Local theme changes for the alert and its action.
  final NevoAlpinaThemeOverrides? overrides;

  /// Stable anchor, typically the control that opens the alert.
  final Widget child;

  @override
  State<NevoAlpinaFeedbackDialog> createState() => _FeedbackDialogState();
}

class _FeedbackDialogState extends State<NevoAlpinaFeedbackDialog> {
  final _scope = FocusScopeNode(
    traversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
  );
  final _action = FocusNode();
  final _updates = ValueNotifier(0);
  RawDialogRoute<void>? _route;
  late NevoAlpinaThemeData _theme;
  late NevoAlpinaAccessibilityPreferences _preferences;
  bool _requested = false;
  bool _scheduled = false;

  void _synchronize() {
    if (_scheduled) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (!mounted) return;
      if (!widget.open) {
        if (_route != null) {
          _removeRoute();
          _restoreAfterFrame();
        }
        return;
      }
      if (_route != null) {
        _updates.value++;
        return;
      }
      _requested = false;
      _route = RawDialogRoute<void>(
        barrierDismissible: false,
        barrierColor: _theme.colors[NevoAlpinaColorRole.surfaceBackdrop]
            .withValues(alpha: 0.45),
        transitionDuration: Duration.zero,
        traversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
        pageBuilder: (context, animation, secondaryAnimation) =>
            ListenableBuilder(
              listenable: _updates,
              builder: (context, child) => NevoAlpinaTheme(
                data: _theme,
                accessibilityPreferences: _preferences,
                child: Builder(builder: _buildAlert),
              ),
            ),
      );
      Navigator.of(context).push(_route!);
      _action.requestFocus();
    });
  }

  void _removeRoute() {
    final route = _route;
    _route = null;
    if (route != null && route.isActive) route.navigator!.removeRoute(route);
  }

  void _restoreAfterFrame({bool anchorRemoved = false}) {
    final trigger = anchorRemoved ? null : widget.triggerFocusNode;
    final fallback = widget.fallbackFocusNode;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.open) return;
      for (final node in [trigger, fallback]) {
        if (node != null &&
            node.context?.mounted == true &&
            node.parent != null &&
            node.canRequestFocus) {
          node.requestFocus();
          break;
        }
      }
    });
  }

  void _close() {
    if (_requested || !widget.open) return;
    _requested = true;
    widget.onClose();
  }

  @override
  void dispose() {
    if (_route != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _removeRoute();
        _disposeResources();
      });
      _restoreAfterFrame(anchorRemoved: true);
    } else {
      _disposeResources();
    }
    super.dispose();
  }

  void _disposeResources() {
    _action.dispose();
    _scope.dispose();
    _updates.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _theme = NevoAlpinaTheme.of(context, overrides: widget.overrides);
    _preferences = NevoAlpinaTheme.accessibilityOf(context);
    _synchronize();
    return widget.child;
  }

  Widget _buildAlert(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context);
    final metrics = theme.metrics;
    final colors = theme.colors;
    final primary = colors[NevoAlpinaColorRole.textPrimary];
    final radius = BorderRadius.circular(
      metrics[NevoAlpinaMetric.radiusDialog],
    );
    final inset = metrics[NevoAlpinaMetric.spacingSection];
    return PopScope(
      canPop: false,
      child: CallbackShortcuts(
        bindings: {const SingleActivator(LogicalKeyboardKey.escape): _close},
        child: FocusScope(
          node: _scope,
          child: Dialog(
            semanticsRole: SemanticsRole.alertDialog,
            backgroundColor: Colors.transparent,
            elevation: 0,
            insetPadding: EdgeInsets.all(
              metrics[NevoAlpinaMetric.spacingGroup],
            ),
            constraints: const BoxConstraints(maxWidth: 384),
            child: Semantics(
              scopesRoute: true,
              explicitChildNodes: true,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors[NevoAlpinaColorRole.surfaceGroup],
                  borderRadius: radius,
                  boxShadow: [
                    theme.effects.elevation(NevoAlpinaElevationRole.dialog),
                  ],
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(inset),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: metrics[NevoAlpinaMetric.spacingControl],
                    children: [
                      Semantics(
                        header: true,
                        namesRoute: true,
                        child: Text(
                          widget.title,
                          style: theme.typography[NevoAlpinaTextRole.title]
                              .copyWith(color: primary),
                        ),
                      ),
                      Text(
                        widget.message,
                        style: theme.typography[NevoAlpinaTextRole.body]
                            .copyWith(color: primary),
                      ),
                      if (widget.guidance != null)
                        Text(
                          widget.guidance!,
                          style: theme.typography[NevoAlpinaTextRole.help]
                              .copyWith(
                                color:
                                    colors[NevoAlpinaColorRole.textSecondary],
                              ),
                        ),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: NevoAlpinaButton(
                          label: widget.actionLabel,
                          focusNode: _action,
                          onPressed: _close,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
