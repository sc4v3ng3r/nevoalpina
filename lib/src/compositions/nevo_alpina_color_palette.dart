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
    this.inline = false,
    this.labelWidth = 144,
    this.valueWidth = 76,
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

  /// Places the options between the label and value when the palette fits.
  final bool inline;

  /// Width reserved for the label when [inline] fits.
  final double labelWidth;

  /// Width reserved for the selected name when [inline] fits.
  final double valueWidth;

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

    final label = ExcludeSemantics(
      child: Text(
        widget.label,
        style: theme.typography[NevoAlpinaTextRole.label].copyWith(
          color: textColor,
        ),
      ),
    );
    final help = widget.help == null
        ? null
        : Text(
            widget.help!,
            style: theme.typography[NevoAlpinaTextRole.help].copyWith(
              color: theme.colors[NevoAlpinaColorRole.textSecondary],
            ),
          );
    final value = currentOption == null
        ? null
        : ExcludeSemantics(
            child: Text(
              currentOption.label,
              textAlign: widget.inline ? TextAlign.end : null,
              style: theme.typography[NevoAlpinaTextRole.body].copyWith(
                color: widget.inline
                    ? theme.colors[NevoAlpinaColorRole.textSecondary]
                    : textColor,
                fontWeight: widget.inline ? FontWeight.w500 : null,
              ),
            ),
          );

    Widget options({required bool horizontal}) => RadioGroup<T>(
      groupValue: currentOption?.value,
      onChanged: _select,
      child: Semantics(
        label: widget.label,
        child: Wrap(
          alignment: horizontal ? WrapAlignment.end : WrapAlignment.start,
          spacing: horizontal
              ? theme.metrics[NevoAlpinaMetric.borderHairline]
              : spacing,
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
                inlineStyle: widget.inline,
              ),
            if (!widget.inline) ?value,
          ],
        ),
      ),
    );

    if (!widget.inline) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: spacing,
        children: [label, options(horizontal: false), ?help],
      );
    }

    final target = theme.metrics[NevoAlpinaMetric.sizeTarget];
    final pitch = target + theme.metrics[NevoAlpinaMetric.borderHairline];
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal =
            constraints.hasBoundedWidth &&
            constraints.maxWidth >=
                widget.labelWidth +
                    widget.valueWidth +
                    widget.options.length * pitch;
        return Flex(
          direction: horizontal ? Axis.horizontal : Axis.vertical,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: horizontal
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          spacing: horizontal ? 0 : spacing,
          children: [
            SizedBox(
              width: horizontal ? widget.labelWidth : null,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [label, ?help],
              ),
            ),
            Flexible(
              flex: horizontal ? 1 : 0,
              fit: FlexFit.tight,
              child: options(horizontal: horizontal),
            ),
            SizedBox(
              width: horizontal ? widget.valueWidth : null,
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  start: horizontal ? spacing : 0,
                ),
                child: value,
              ),
            ),
          ],
        );
      },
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
    required this.inlineStyle,
  });

  final NevoAlpinaColorOption<T> option;
  final NevoAlpinaThemeData theme;
  final bool enabled;
  final bool selected;
  final bool inlineStyle;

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
                inlineStyle: widget.inlineStyle,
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
              inlineStyle: widget.inlineStyle,
            ),
          );
    return Tooltip(
      message: option.label,
      excludeFromSemantics: true,
      child: Semantics(container: true, label: option.label, child: child),
    );
  }
}
