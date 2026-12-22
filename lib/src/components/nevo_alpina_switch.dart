import 'package:flutter/widgets.dart';

import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';
import 'control_surface.dart';

// TODO: O label tem que ser opcional, podemos querer somente o Switch sem o label.
/// A binary setting with a labeled, position-based indicator.
final class NevoAlpinaSwitch extends StatefulWidget {
  /// Creates a switch that updates its displayed value on activation.
  const NevoAlpinaSwitch({
    super.key,
    required this.label,
    required this.initialValue,
    required this.onChanged,
    this.description,
    this.focusNode,
    this.overrides,
  });

  /// Visible and accessible name of the setting.
  final String label;

  /// The initial setting. Supplying a different value synchronizes the switch.
  final bool initialValue;

  /// Receives the new value once per activation. Null disables the switch.
  final ValueChanged<bool>? onChanged;

  /// Optional guidance shown below the label and announced with it.
  final String? description;

  /// Optional keyboard focus node owned by the caller.
  final FocusNode? focusNode;

  /// Instance adjustments applied over the nearest theme.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  State<NevoAlpinaSwitch> createState() => _NevoAlpinaSwitchState();
}

final class _NevoAlpinaSwitchState extends State<NevoAlpinaSwitch> {
  late bool _value = widget.initialValue;

  @override
  void didUpdateWidget(NevoAlpinaSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _value = widget.initialValue;
    }
  }

  void _toggle() {
    final next = !_value;
    setState(() => _value = next);
    widget.onChanged?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: widget.overrides);
    final colors = theme.colors;
    final metrics = theme.metrics;
    final enabled = widget.onChanged != null;
    final highContrast = NevoAlpinaTheme.accessibilityOf(context).highContrast;
    final thumb = metrics[NevoAlpinaMetric.sizeGlyph];
    final height = metrics[NevoAlpinaMetric.sizeSwitch];
    final radius = BorderRadius.circular(metrics[NevoAlpinaMetric.radiusRound]);
    final ring = metrics[NevoAlpinaMetric.borderFocus];
    final outline =
        colors[highContrast
            ? NevoAlpinaColorRole.textPrimary
            : NevoAlpinaColorRole.borderControl];

    return ControlSurface(
      label: widget.description == null
          ? widget.label
          : '${widget.label}\n${widget.description}',
      toggled: _value,
      focusNode: widget.focusNode,
      onPressed: enabled ? _toggle : null,
      builder:
          (context, {required focused, required hovered, required pressed}) {
            final track = switch ((enabled, _value, pressed, hovered)) {
              (false, _, _, _) => NevoAlpinaColorRole.surfaceDisabled,
              (true, true, true, _) => NevoAlpinaColorRole.actionPressed,
              (true, true, false, true) => NevoAlpinaColorRole.actionHover,
              (true, true, false, false) => NevoAlpinaColorRole.actionPrimary,
              (true, false, true, _) => NevoAlpinaColorRole.textPrimary,
              (true, false, false, true) => NevoAlpinaColorRole.textSecondary,
              (true, false, false, false) => NevoAlpinaColorRole.borderControl,
            };
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.label,
                        style: theme.typography[NevoAlpinaTextRole.label]
                            .copyWith(
                              color:
                                  colors[enabled || highContrast
                                      ? NevoAlpinaColorRole.textPrimary
                                      : NevoAlpinaColorRole.textSecondary],
                            ),
                      ),
                      if (widget.description != null)
                        Text(
                          widget.description!,
                          style: theme.typography[NevoAlpinaTextRole.help]
                              .copyWith(
                                color:
                                    colors[highContrast
                                        ? NevoAlpinaColorRole.textPrimary
                                        : NevoAlpinaColorRole.textSecondary],
                              ),
                        ),
                    ],
                  ),
                ),
                SizedBox(width: metrics[NevoAlpinaMetric.spacingCompact]),
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: radius,
                    border: focused
                        ? Border.all(
                            color:
                                colors[_value
                                    ? NevoAlpinaColorRole.surfaceBackdrop
                                    : NevoAlpinaColorRole.focusRing],
                            width: ring,
                          )
                        : null,
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(ring * 2),
                    child: SizedBox(
                      width: height + thumb,
                      height: height,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: colors[track],
                          borderRadius: radius,
                          border: !enabled || highContrast
                              ? Border.all(
                                  color: outline,
                                  width:
                                      metrics[NevoAlpinaMetric.borderHairline],
                                )
                              : null,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: (height - thumb).clamp(0, height) / 2,
                          ),
                          child: Align(
                            alignment: _value
                                ? AlignmentDirectional.centerEnd
                                : AlignmentDirectional.centerStart,
                            child: SizedBox.square(
                              dimension: thumb,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: enabled
                                      ? colors[NevoAlpinaColorRole.surfaceGroup]
                                      : outline,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
    );
  }
}
