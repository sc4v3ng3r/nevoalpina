// The SDK-only design system uses Flutter's built-in Material controls.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';
import 'nevo_alpina_text_field.dart' show NevoAlpinaFieldFrame;

/// A choice with a stable [value] independent of its display label.
@immutable
final class NevoAlpinaOption<T> {
  /// Creates a selectable option unless [enabled] is false.
  const NevoAlpinaOption({
    required this.value,
    required this.label,
    this.enabled = true,
  });

  /// Identity returned when the caller confirms this choice.
  final T value;

  /// Display text, which may be localized.
  final String label;

  /// Whether this option can be chosen.
  final bool enabled;
}

/// A menu that retains its last confirmed selection, even when unavailable.
final class NevoAlpinaSelect<T> extends StatefulWidget {
  /// Creates a selector. No menu opens in read-only mode, when [onChanged]
  /// is null, or when [options] contains no available choices.
  const NevoAlpinaSelect({
    super.key,
    this.label,
    required this.options,
    this.initialValue,
    this.onChanged,
    this.focusNode,
    this.readOnly = false,
    this.hint,
    this.help,
    this.overrides,
  });

  /// Persistent label and accessible name.
  final String? label;

  /// Ordered menu entries with unique values.
  final List<NevoAlpinaOption<T>> options;

  /// Initial option. Changing its identity synchronizes the confirmed choice.
  final NevoAlpinaOption<T>? initialValue;

  /// Reports a newly confirmed choice by its identity.
  final ValueChanged<T>? onChanged;

  /// Caller-owned focus node for the menu trigger.
  final FocusNode? focusNode;

  /// Whether to present the current value as plain text.
  final bool readOnly;

  /// Prompt to show when [initialValue] is absent.
  final String? hint;

  /// Supporting text, including any reason for unavailability.
  final String? help;

  /// Appearance adjustments local to the selector and its menu.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  State<NevoAlpinaSelect<T>> createState() => _SelectState<T>();
}

class _SelectState<T> extends State<NevoAlpinaSelect<T>> {
  final _ownedFocus = FocusNode();
  FocusNode get _focus => widget.focusNode ?? _ownedFocus;
  late NevoAlpinaOption<T>? _selectedOption = widget.initialValue;

  @override
  void dispose() {
    _ownedFocus.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(NevoAlpinaSelect<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    final previous = oldWidget.initialValue;
    final supplied = widget.initialValue;
    if ((previous == null) != (supplied == null) ||
        previous?.value != supplied?.value) {
      _selectedOption = supplied;
    }
  }

  NevoAlpinaOption<T>? get _confirmedOption {
    final retained = _selectedOption;
    if (retained == null) return null;
    return widget.options
            .where((option) => option.value == retained.value)
            .firstOrNull ??
        (widget.initialValue?.value == retained.value
            ? widget.initialValue
            : null) ??
        retained;
  }

  void _confirm(NevoAlpinaOption<T> option) {
    if (_selectedOption != null && _selectedOption!.value == option.value) {
      return;
    }
    setState(() => _selectedOption = option);
    widget.onChanged?.call(option.value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: widget.overrides);
    final first = widget.options.indexWhere((option) => option.enabled);
    final enabled = !widget.readOnly && widget.onChanged != null && first >= 0;
    final confirmed = _confirmedOption;
    final text = confirmed?.label ?? widget.hint ?? '';
    final body = theme.typography[NevoAlpinaTextRole.body];
    final style = body.copyWith(
      color:
          theme.colors[(enabled || widget.readOnly) && confirmed != null
              ? NevoAlpinaColorRole.textPrimary
              : NevoAlpinaColorRole.textSecondary],
    );

    Widget child;
    if (widget.readOnly) {
      child = Text(text, style: style);
    } else if (!enabled) {
      child = _trigger(theme, text, style, null);
    } else {
      assert(
        widget.options.map((option) => option.value).toSet().length ==
            widget.options.length,
        'Select option values must be unique.',
      );
      child = MenuAnchor(
        childFocusNode: _focus,
        onClose: () {
          if (_focus.canRequestFocus) _focus.requestFocus();
        },
        style: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(
            theme.colors[NevoAlpinaColorRole.surfaceGroup],
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                theme.metrics[NevoAlpinaMetric.radiusField],
              ),
            ),
          ),
        ),
        menuChildren: [
          for (final (index, option) in widget.options.indexed)
            _menuItem(theme, option, index == first),
        ],
        builder: (context, controller, _) => CallbackShortcuts(
          bindings: {
            const SingleActivator(LogicalKeyboardKey.arrowDown):
                controller.open,
          },
          child: _trigger(
            theme,
            text,
            style,
            controller.isOpen ? controller.close : controller.open,
          ),
        ),
      );
    }

    return NevoAlpinaFieldFrame(
      theme: theme,
      label: widget.label,
      help: widget.help,
      enabled: enabled,
      readOnly: widget.readOnly,
      child: child,
    );
  }

  Widget _trigger(
    NevoAlpinaThemeData theme,
    String text,
    TextStyle style,
    VoidCallback? onPressed,
  ) {
    final metrics = theme.metrics;
    return TextButton(
      focusNode: _focus,
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: metrics[NevoAlpinaMetric.spacingControl],
        ),
        minimumSize: Size(0, metrics[NevoAlpinaMetric.sizeField]),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        overlayColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        animationDuration: Duration.zero,
      ),
      child: Semantics(
        label: widget.label,
        value: text,
        hint: widget.help,
        excludeSemantics: true,
        child: Row(
          spacing: metrics[NevoAlpinaMetric.spacingCompact],
          children: [
            Expanded(child: Text(text, style: style)),
            Icon(
              Icons.expand_more,
              size: metrics[NevoAlpinaMetric.sizeGlyph],
              color: theme.colors[NevoAlpinaColorRole.iconDefault],
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(
    NevoAlpinaThemeData theme,
    NevoAlpinaOption<T> option,
    bool autofocus,
  ) {
    final selected =
        _selectedOption != null && _selectedOption!.value == option.value;
    final colors = theme.colors;
    return MenuItemButton(
      key: ValueKey(option.value),
      autofocus: autofocus,
      onPressed: option.enabled ? () => _confirm(option) : null,
      style: ButtonStyle(
        textStyle: WidgetStatePropertyAll(
          theme.typography[NevoAlpinaTextRole.body],
        ),
        foregroundColor: WidgetStatePropertyAll(
          colors[!option.enabled
              ? NevoAlpinaColorRole.textSecondary
              : selected
              ? NevoAlpinaColorRole.selectionText
              : NevoAlpinaColorRole.textPrimary],
        ),
        overlayColor: WidgetStatePropertyAll(
          colors[NevoAlpinaColorRole.surfaceHover],
        ),
        side: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.focused)
              ? BorderSide(
                  color: colors[NevoAlpinaColorRole.focusRing],
                  width: theme.metrics[NevoAlpinaMetric.borderFocus],
                )
              : BorderSide.none,
        ),
      ),
      trailingIcon: selected
          ? Icon(Icons.check, size: theme.metrics[NevoAlpinaMetric.sizeGlyph])
          : null,
      child: Semantics(selected: selected, child: Text(option.label)),
    );
  }
}
