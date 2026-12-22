// Use the SDK tooltip to expose each swatch name to pointer users.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' show Tooltip;
import 'package:flutter/widgets.dart';

import '../components/nevo_alpina_swatch.dart' show NevoAlpinaSwatchFace;
import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';

/// A color choice identified independently of its label and fill.
@immutable
final class NevoAlpinaColorOption<T extends Object> {
  /// Creates an enabled choice unless [enabled] is false.
  const NevoAlpinaColorOption({
    required this.value,
    required this.label,
    this.color,
    this.enabled = true,
  });

  /// Stable, non-null identifier unique within the palette.
  final T value;

  /// Name shown when selected and exposed to assistive technology.
  final String label;

  /// Null represents an explicit no-color choice. Transparent paint is a color.
  final Color? color;

  /// Whether the user may choose this color.
  final bool enabled;
}

/// A single-choice color group with one keyboard traversal stop.
///
/// Arrow keys cycle through available options in the supplied order.
final class NevoAlpinaColorPalette<T extends Object> extends StatefulWidget {
  /// Creates a palette. Duplicate option values throw [ArgumentError].
  NevoAlpinaColorPalette({
    super.key,
    required this.label,
    required List<NevoAlpinaColorOption<T>> options,
    this.selected,
    this.onChanged,
    this.help,
    this.overrides,
  }) : options = List.unmodifiable(options) {
    final optionValues = <T>{};

    for (final option in options) {
      if (!optionValues.add(option.value)) {
        throw ArgumentError.value(
          option.value,
          'options',
          'Duplicate color ID.',
        );
      }
    }
  }

  /// Visible label of the group.
  final String label;

  /// Ordered choices. Only the supplied options are displayed.
  final List<NevoAlpinaColorOption<T>> options;

  /// Initial option ID. A different supplied ID replaces the local selection.
  /// Null means no selection, even when a no-color option exists.
  final T? selected;

  /// Reports the newly selected option ID. Null disables the entire group.
  final ValueChanged<T>? onChanged;

  /// Additional guidance or a reason for unavailability.
  final String? help;

  /// Adjustments applied to the palette and its swatches.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  State<NevoAlpinaColorPalette<T>> createState() =>
      _NevoAlpinaColorPaletteState<T>();
}

final class _NevoAlpinaColorPaletteState<T extends Object>
    extends State<NevoAlpinaColorPalette<T>> {
  late T? _selected = widget.selected;

  @override
  void didUpdateWidget(NevoAlpinaColorPalette<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) _selected = widget.selected;
  }

  void _select(T? value) {
    if (value == null || value == _selected || widget.onChanged == null) return;
    setState(() => _selected = value);
    widget.onChanged?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: widget.overrides);
    final textColor = theme.colors[NevoAlpinaColorRole.textPrimary];
    final spacing = theme.metrics[NevoAlpinaMetric.spacingMicro];

    final currentOption = widget.options
        .where((option) => option.value == _selected)
        .firstOrNull;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: spacing,
      children: [
        ExcludeSemantics(
          child: Text(
            widget.label,
            style: theme.typography[NevoAlpinaTextRole.label].copyWith(
              color: textColor,
            ),
          ),
        ),
        RadioGroup<T>(
          groupValue: currentOption?.value,
          onChanged: _select,
          child: Semantics(
            label: widget.label,
            child: Wrap(
              spacing: spacing,
              runSpacing: spacing,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final option in widget.options)
                  _PaletteChoice<T>(
                    key: ValueKey(option.value),
                    option: option,
                    theme: theme,
                    enabled: widget.onChanged != null && option.enabled,
                    selected: option.value == _selected,
                  ),
                if (currentOption != null)
                  ExcludeSemantics(
                    child: Text(
                      currentOption.label,
                      style: theme.typography[NevoAlpinaTextRole.body].copyWith(
                        color: textColor,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (widget.help != null)
          Text(
            widget.help!,
            style: theme.typography[NevoAlpinaTextRole.help].copyWith(
              color: theme.colors[NevoAlpinaColorRole.textSecondary],
            ),
          ),
      ],
    );
  }
}

final class _PaletteChoice<T extends Object> extends StatefulWidget {
  const _PaletteChoice({
    required super.key,
    required this.option,
    required this.theme,
    required this.enabled,
    required this.selected,
  });

  final NevoAlpinaColorOption<T> option;
  final NevoAlpinaThemeData theme;
  final bool enabled;
  final bool selected;

  @override
  State<_PaletteChoice<T>> createState() => _PaletteChoiceState<T>();
}

final class _PaletteChoiceState<T extends Object>
    extends State<_PaletteChoice<T>> {
  final _focus = FocusNode();

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final option = widget.option;
    // A disabled selected radio would become the SDK group's only Tab target.
    // Keep unavailable choices visible and readable outside its registry.
    final child = widget.enabled
        ? RawRadio<T>(
            value: option.value,
            groupRegistry: RadioGroup.maybeOf<T>(context),
            focusNode: _focus,
            mouseCursor: const WidgetStatePropertyAll(SystemMouseCursors.click),
            autofocus: false,
            toggleable: false,
            enabled: true,
            builder: (context, state) => ColoredBox(
              color: const Color(0x00000000),
              child: NevoAlpinaSwatchFace(
                theme: widget.theme,
                color: option.color,
                selected: widget.selected,
                focused: state.states.contains(WidgetState.focused),
                hovered: state.states.contains(WidgetState.hovered),
                pressed: state.downPosition != null,
              ),
            ),
          )
        : Semantics(
            enabled: false,
            checked: widget.selected,
            inMutuallyExclusiveGroup: true,
            child: NevoAlpinaSwatchFace(
              theme: widget.theme,
              color: option.color,
              selected: widget.selected,
            ),
          );
    return Tooltip(
      message: option.label,
      excludeFromSemantics: true,
      child: Semantics(container: true, label: option.label, child: child),
    );
  }
}
