// Use the SDK's Material icon set without a separate UI package.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' show Icons;
import 'package:flutter/widgets.dart';

import '../foundations/nevo_alpina_colors.dart';
import '../foundations/nevo_alpina_metrics.dart';
import '../foundations/nevo_alpina_typography.dart';
import '../theme/nevo_alpina_theme.dart';
import '../theme/nevo_alpina_theme_data.dart';

/// Meaning of a passive status presentation.
/// TODO: renomear para NevoAlpinaStatusType
enum NevoAlpinaStatusTone {
  /// Informational or idle state.
  neutral,

  /// The operation is still running.
  inProgress,

  /// The operation completed successfully.
  success,

  /// The operation failed.
  error,
}

/// A passive, single live region with a static symbol and caller-provided text.
class NevoAlpinaStatusIndicator extends StatelessWidget {
  /// Creates a status with an optional detail message.
  const NevoAlpinaStatusIndicator({
    super.key,
    required this.tone,
    required this.label,
    // TODO: Remover a message, não teremos essa propriedade.
    this.message,
    this.overrides,
  });

  /// Chooses the background, foreground and decorative symbol.
  final NevoAlpinaStatusTone tone;

  /// Localized description of the current state, also read by screen readers.
  final String label;

  /// Optional supporting text announced together with [label].
  final String? message;

  /// Visual changes applied only to this indicator.
  final NevoAlpinaThemeOverrides? overrides;

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: overrides);
    final metrics = theme.metrics;
    final (icon, background, foreground) = switch (tone) {
      NevoAlpinaStatusTone.neutral => (
        Icons.info_outline,
        NevoAlpinaColorRole.surfaceDisabled,
        NevoAlpinaColorRole.textSecondary,
      ),
      NevoAlpinaStatusTone.inProgress => (
        Icons.hourglass_top,
        NevoAlpinaColorRole.surfaceHover,
        NevoAlpinaColorRole.feedbackInfo,
      ),
      NevoAlpinaStatusTone.success => (
        Icons.check_circle_outline,
        NevoAlpinaColorRole.feedbackSuccessBackground,
        NevoAlpinaColorRole.feedbackSuccess,
      ),
      NevoAlpinaStatusTone.error => (
        Icons.error_outline,
        NevoAlpinaColorRole.feedbackErrorBackground,
        NevoAlpinaColorRole.feedbackError,
      ),
    };
    final ink = theme.colors[foreground];
    final hasMessage = message?.isNotEmpty ?? false;
    return Semantics(
      container: true,
      liveRegion: true,
      excludeSemantics: true,
      label: hasMessage ? '$label\n$message' : label,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: metrics[NevoAlpinaMetric.spacingMicro],
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colors[background],
              borderRadius: BorderRadius.circular(
                metrics[NevoAlpinaMetric.radiusRound],
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: metrics[NevoAlpinaMetric.spacingCompact],
                vertical: metrics[NevoAlpinaMetric.spacingMicro],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: metrics[NevoAlpinaMetric.spacingCompact],
                children: [
                  // TODO: Permitir que o icone seja customizavel!
                  // TODO: Inclusive permitindo ser opcional o icone, cor, tamanho e etc.!
                  // Não somente o IconData
                  //
                  Icon(
                    icon,
                    color: ink,
                    size: metrics[NevoAlpinaMetric.sizeGlyph],
                  ),
                  Flexible(
                    child: Text(
                      label,
                      style: theme.typography[NevoAlpinaTextRole.status]
                          .copyWith(color: ink),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (hasMessage)
            Text(
              message!,
              style: theme.typography[NevoAlpinaTextRole.help].copyWith(
                color: ink,
              ),
            ),
        ],
      ),
    );
  }
}
