// Use the SDK's Material icon set without a separate UI package.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' show Icons;
import 'package:flutter/widgets.dart';

import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_effects.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';
import 'control_surface.dart';

/// Visual emphasis of a [NevoAlpinaButton].
enum NevoAlpinaButtonHierarchy {
  /// Filled action for the main task.
  primary,

  /// Outlined action for a supporting task.
  secondary,
}

/// An action with a stable footprint while the caller reports progress.
/// TODO: O ideal é ter estilos que definem o comportamento.
/// Estilo regular por padrão para o botão funcionar normalmente
/// Estilo loading, para que o botão assuma o estilo de loading.
/// Isso evita probelmas e complexidade no desenvolvimento.
/// Pode ate ter construtor factory retornando estilo especifico do botão.
class NevoAlpinaButton extends StatelessWidget {
  /// Creates a primary button by default.
  const NevoAlpinaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.hierarchy = NevoAlpinaButtonHierarchy.primary,
    this.loadingLabel,
    this.leading,
    this.restingGradient,
    this.focusNode,
    this.overrides,
  });

  /// Visible action text, retained during loading.
  final String label;

  /// Runs once per activation. A null callback disables the button.
  final VoidCallback? onPressed;

  /// Visual emphasis of the button.
  final NevoAlpinaButtonHierarchy hierarchy;

  /// A localized progress announcement. A non-null value blocks activation
  /// and shows a static hourglass until the caller clears it.
  final String? loadingLabel;

  /// Decorative content placed before the label.
  final Widget? leading;

  /// Optional fill at rest. Interaction and high contrast use solid roles.
  final Gradient? restingGradient;

  /// Optional keyboard focus node owned by the caller.
  final FocusNode? focusNode;

  /// Visual changes applied only to this button.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: overrides);
    final colors = theme.colors;
    final metrics = theme.metrics;
    final highContrast = NevoAlpinaTheme.accessibilityOf(context).highContrast;
    final primary = hierarchy == NevoAlpinaButtonHierarchy.primary;
    final loading = loadingLabel != null;
    final disabled = onPressed == null && !loading;
    final ink =
        colors[disabled
            ? NevoAlpinaColorRole.textSecondary
            : primary
            ? NevoAlpinaColorRole.textInverse
            : NevoAlpinaColorRole.textPrimary];
    final glyph = metrics[NevoAlpinaMetric.sizeGlyph];
    final slot = glyph + metrics[NevoAlpinaMetric.spacingMicro];

    return ControlSurface(
      label: loadingLabel ?? label,
      liveRegion: loading,
      onPressed: loading ? null : onPressed,
      focusNode: focusNode,
      builder:
          (context, {required focused, required hovered, required pressed}) {
            final fill = switch ((primary, disabled, pressed, hovered)) {
              (_, true, _, _) => NevoAlpinaColorRole.surfaceDisabled,
              (true, _, true, _) => NevoAlpinaColorRole.actionPressed,
              (true, _, _, true) => NevoAlpinaColorRole.actionHover,
              (true, _, _, _) => NevoAlpinaColorRole.actionPrimary,
              (false, _, true, _) => NevoAlpinaColorRole.surfacePressed,
              (false, _, _, true) => NevoAlpinaColorRole.surfaceHover,
              _ => NevoAlpinaColorRole.surfaceGroup,
            };
            return DecoratedBox(
              decoration: BoxDecoration(
                color: colors[fill],
                gradient:
                    !highContrast &&
                        !disabled &&
                        !loading &&
                        !focused &&
                        !hovered &&
                        !pressed
                    ? restingGradient
                    : null,
                borderRadius: BorderRadius.circular(
                  metrics[NevoAlpinaMetric.radiusRound],
                ),
                border: focused
                    ? Border.all(
                        color: colors[NevoAlpinaColorRole.surfaceBackdrop],
                        width: metrics[NevoAlpinaMetric.borderFocus],
                      )
                    : primary || disabled
                    ? null
                    : Border.all(
                        color: colors[NevoAlpinaColorRole.borderControl],
                        width: metrics[NevoAlpinaMetric.borderHairline],
                      ),
                boxShadow: disabled || pressed
                    ? null
                    : [
                        theme.effects.elevation(
                          NevoAlpinaElevationRole.control,
                        ),
                      ],
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: metrics[NevoAlpinaMetric.sizeAction],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: metrics[NevoAlpinaMetric.spacingControl],
                    vertical: metrics[NevoAlpinaMetric.spacingMicro],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: slot,
                        child: loading
                            ? Icon(Icons.hourglass_top, size: glyph, color: ink)
                            : leading == null
                            ? null
                            : Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: leading,
                              ),
                      ),
                      Flexible(
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          style: theme.typography[NevoAlpinaTextRole.action]
                              .copyWith(color: ink),
                        ),
                      ),
                      SizedBox(width: slot),
                    ],
                  ),
                ),
              ),
            );
          },
    );
  }
}
