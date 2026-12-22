import 'dart:ui' show SemanticsValidationResult;

// The SDK-only design system uses Flutter's built-in Material controls.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';

/// A labeled, single-line editor with host-supplied validation and guidance.
final class NevoAlpinaTextField extends StatelessWidget {
  /// Creates an editable field by default. The caller owns [controller] and
  /// any supplied [focusNode] throughout their lifetimes.
  const NevoAlpinaTextField({
    super.key,
    required this.label,
    required this.controller,
    this.focusNode,
    this.onChanged,
    this.enabled = true,
    this.readOnly = false,
    this.hint,
    this.help,
    this.error,
    this.unit,
    this.overrides,
  });

  /// Persistent label and accessible name.
  final String label;

  /// Supplies the draft and selection and receives user edits.
  final TextEditingController controller;

  /// Optional focus node used while the editor is mounted.
  final FocusNode? focusNode;

  /// Reports edits made by the user, excluding programmatic changes.
  final ValueChanged<String>? onChanged;

  /// Whether the editor accepts input. Defaults to true.
  final bool enabled;

  /// Shows the full value as wrapping, selectable text when true.
  final bool readOnly;

  /// Prompt displayed while the editor is empty.
  final String? hint;

  /// Guidance below the control when no [error] is present.
  final String? help;

  /// Validation message displayed without replacing the draft.
  final String? error;

  /// Unit displayed beside the value and included in the accessible name.
  final String? unit;

  /// Appearance adjustments local to this field.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: overrides);
    final body = theme.typography[NevoAlpinaTextRole.body];
    final secondary = theme.colors[NevoAlpinaColorRole.textSecondary];
    final style = body.copyWith(
      color: error != null
          ? theme.colors[NevoAlpinaColorRole.feedbackError]
          : enabled || readOnly
          ? theme.colors[NevoAlpinaColorRole.textPrimary]
          : secondary,
    );
    final name = unit == null ? label : '$label ($unit)';
    return NevoAlpinaFieldFrame(
      theme: theme,
      label: label,
      enabled: enabled,
      readOnly: readOnly,
      help: help,
      error: error,
      child: readOnly
          ? ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (context, value, _) =>
                  Text([value.text, ?unit].join(' '), style: style),
            )
          : Semantics(
              label: name,
              hint: error ?? help,
              validationResult: error == null
                  ? SemanticsValidationResult.none
                  : SemanticsValidationResult.invalid,
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                enabled: enabled,
                onChanged: onChanged,
                style: style,
                cursorColor: theme.colors[NevoAlpinaColorRole.actionPrimary],
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  isDense: true,
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: theme.metrics[NevoAlpinaMetric.spacingControl],
                  ),
                  hintText: hint,
                  hintStyle: body.copyWith(color: secondary),
                  suffix: unit == null
                      ? null
                      : ExcludeSemantics(
                          child: Text(
                            unit!,
                            style: body.copyWith(color: secondary),
                          ),
                        ),
                ),
              ),
            ),
    );
  }
}

/// Internal presentation shared by the text editor and the menu anchor.
final class NevoAlpinaFieldFrame extends StatefulWidget {
  /// Layout for a labeled field and its optional feedback.
  const NevoAlpinaFieldFrame({
    super.key,
    required this.theme,
    required this.label,
    required this.enabled,
    required this.readOnly,
    required this.child,
    this.help,
    this.error,
  });

  /// Resolved appearance of the control.
  final NevoAlpinaThemeData theme;

  /// Persistent label for the control.
  final String label;

  /// Whether pointer interaction is enabled.
  final bool enabled;

  /// Whether to use a plain text presentation.
  final bool readOnly;

  /// Optional supporting text.
  final String? help;

  /// Optional validation message.
  final String? error;

  /// The editor, menu anchor, or static value.
  final Widget child;

  @override
  State<NevoAlpinaFieldFrame> createState() => _FieldFrameState();
}

class _FieldFrameState extends State<NevoAlpinaFieldFrame> {
  bool _focused = false;
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    final colors = theme.colors;
    final message = widget.error ?? widget.help;
    final readOnly = widget.readOnly;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: theme.metrics[NevoAlpinaMetric.spacingMicro],
      children: [
        ExcludeSemantics(
          excluding: !readOnly,
          child: Text(
            widget.label,
            style: theme.typography[NevoAlpinaTextRole.label].copyWith(
              color: colors[NevoAlpinaColorRole.textPrimary],
            ),
          ),
        ),
        if (readOnly)
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: theme.metrics[NevoAlpinaMetric.spacingControl],
            ),
            child: SelectionArea(child: widget.child),
          )
        else
          _interactiveSurface(context),
        if (message != null)
          ExcludeSemantics(
            excluding: !readOnly,
            child: Text(
              message,
              style: theme.typography[NevoAlpinaTextRole.help].copyWith(
                color:
                    colors[widget.error == null
                        ? NevoAlpinaColorRole.textSecondary
                        : NevoAlpinaColorRole.feedbackError],
              ),
            ),
          ),
      ],
    );
  }

  Widget _interactiveSurface(BuildContext context) {
    final colors = widget.theme.colors;
    final metrics = widget.theme.metrics;
    final enabled = widget.enabled;
    final error = widget.error != null;
    final focused = _focused && enabled;
    final highContrast = NevoAlpinaTheme.accessibilityOf(context).highContrast;
    final radius = BorderRadius.circular(metrics[NevoAlpinaMetric.radiusField]);
    final surface = !enabled
        ? NevoAlpinaColorRole.surfaceDisabled
        : _pressed
        ? NevoAlpinaColorRole.surfacePressed
        : _hovered
        ? NevoAlpinaColorRole.surfaceHover
        : NevoAlpinaColorRole.surfaceField;
    final outline = error
        ? NevoAlpinaColorRole.feedbackError
        : highContrast
        ? NevoAlpinaColorRole.textPrimary
        : enabled && (_pressed || _hovered)
        ? NevoAlpinaColorRole.actionPrimary
        : NevoAlpinaColorRole.borderControl;

    return Focus(
      canRequestFocus: false,
      onFocusChange: (value) => setState(() => _focused = value),
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Listener(
          onPointerDown: (_) => setState(() => _pressed = true),
          onPointerUp: (_) => setState(() => _pressed = false),
          onPointerCancel: (_) => setState(() => _pressed = false),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              border: focused
                  ? Border.all(
                      width: metrics[NevoAlpinaMetric.borderFocus],
                      color: colors[NevoAlpinaColorRole.focusRing],
                    )
                  : null,
            ),
            child: Padding(
              padding: EdgeInsets.all(
                metrics[NevoAlpinaMetric.borderFocus] +
                    metrics[NevoAlpinaMetric.borderHairline],
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: radius,
                  color: colors[surface],
                  border: Border.all(
                    width:
                        metrics[error || highContrast
                            ? NevoAlpinaMetric.borderFocus
                            : NevoAlpinaMetric.borderHairline],
                    color: colors[outline],
                  ),
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: metrics[NevoAlpinaMetric.sizeField],
                  ),
                  child: widget.child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
