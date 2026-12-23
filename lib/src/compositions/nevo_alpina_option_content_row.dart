import 'package:flutter/widgets.dart';

import '../../nevo_alpina.dart';

class NevoAlpinaOptionContentRow extends StatelessWidget {
  final NevoAlpinaThemeOverrides? overrides;
  final String title;
  final String? caption;
  final Widget? content;
  final WrapCrossAlignment wrapCrossAlignment;
  final WrapAlignment wrapAlignment;
  final double textSpacing;

  const NevoAlpinaOptionContentRow({
    super.key,
    this.overrides,
    required this.title,
    this.caption,
    this.content,
    this.wrapAlignment = WrapAlignment.spaceBetween,
    this.wrapCrossAlignment = WrapCrossAlignment.center,
    this.textSpacing = 4.0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context, overrides: overrides);
    return NevoAlpinaTheme.region(
      child: Wrap(
        alignment: wrapAlignment,
        crossAxisAlignment: wrapCrossAlignment,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: textSpacing,

            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: theme.typography[NevoAlpinaTextRole.label],
                ),
              ),
              if (caption != null)
                Semantics(
                  child: Text(
                    caption!,
                    style: theme.typography[NevoAlpinaTextRole.caption]
                        .copyWith(
                          color:
                              theme.colors[NevoAlpinaColorRole.textSecondary],
                        ),
                  ),
                ),
            ],
          ),
          ?content,
        ],
      ),
    );
  }
}
