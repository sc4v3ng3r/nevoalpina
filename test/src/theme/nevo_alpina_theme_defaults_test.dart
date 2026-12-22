import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

void main() {
  group('T008 NevoAlpinaTheme', () {
    test('SCENARIO: empty overrides inherit all resolved values', () {
      // GIVEN a theme with changes across all four groups.
      final base = NevoAlpinaThemeData.light().applyOverrides(
        NevoAlpinaThemeOverrides(
          colors: const {NevoAlpinaColorRole.focusRing: Color(0xFF146437)},
          fontFamily: 'Review Sans',
          metrics: const {NevoAlpinaMetric.borderFocus: 3},
          opacities: const {NevoAlpinaOpacityRole.group: 1},
        ),
      );

      // WHEN applying an empty set of overrides.
      final inherited = base.applyOverrides(NevoAlpinaThemeOverrides());

      // THEN all four immutable groups retain their existing settings.
      expect(
        inherited.colors[NevoAlpinaColorRole.focusRing],
        const Color(0xFF146437),
      );
      expect(
        inherited.typography[NevoAlpinaTextRole.body].fontFamily,
        'Review Sans',
      );
      expect(inherited.metrics[NevoAlpinaMetric.borderFocus], 3);
      expect(inherited.effects.opacity(NevoAlpinaOpacityRole.group), 1);
    });

    test('SCENARIO: apply partial overrides without changing the base', () {
      // GIVEN a light theme with an existing text style adjustment.
      final original = NevoAlpinaThemeData.light().applyOverrides(
        NevoAlpinaThemeOverrides(
          textStyles: const {NevoAlpinaTextRole.body: TextStyle(fontSize: 16)},
        ),
      );

      // WHEN a second adjustment updates one property in each group.
      const newColor = Color(0xFF1B6155);
      const newShadow = BoxShadow(blurRadius: 12);
      final adjusted = original.applyOverrides(
        NevoAlpinaThemeOverrides(
          colors: const {NevoAlpinaColorRole.actionPrimary: newColor},
          metrics: const {NevoAlpinaMetric.spacingGroup: 24},
          elevations: const {NevoAlpinaElevationRole.dialog: newShadow},
          opacities: const {NevoAlpinaOpacityRole.panel: 1},
          fontFamily: 'Preview',
          textStyles: const {
            NevoAlpinaTextRole.body: TextStyle(letterSpacing: 0.25),
          },
        ),
      );

      // THEN each update takes effect and other properties keep their values.
      expect(adjusted.colors[NevoAlpinaColorRole.actionPrimary], newColor);
      expect(
        adjusted.colors[NevoAlpinaColorRole.focusRing],
        const Color(0xFF075FD0),
      );
      expect(
        original.colors[NevoAlpinaColorRole.actionPrimary],
        const Color(0xFF075FD0),
      );
      expect(adjusted.metrics[NevoAlpinaMetric.spacingGroup], 24);
      expect(adjusted.metrics[NevoAlpinaMetric.sizeAction], 36);
      expect(original.metrics[NevoAlpinaMetric.spacingGroup], 16);
      expect(
        adjusted.effects.elevation(NevoAlpinaElevationRole.dialog),
        newShadow,
      );
      expect(
        adjusted.effects.elevation(NevoAlpinaElevationRole.control),
        original.effects.elevation(NevoAlpinaElevationRole.control),
      );
      expect(adjusted.effects.opacity(NevoAlpinaOpacityRole.panel), 1);
      expect(adjusted.effects.opacity(NevoAlpinaOpacityRole.group), 0.81);
      expect(
        adjusted.typography[NevoAlpinaTextRole.body].fontFamily,
        'Preview',
      );
      expect(adjusted.typography[NevoAlpinaTextRole.body].fontSize, 16);
      expect(adjusted.typography[NevoAlpinaTextRole.body].letterSpacing, 0.25);
      expect(original.typography[NevoAlpinaTextRole.body].letterSpacing, 0);
    });

    test('SCENARIO: retain input values after caller changes collections', () {
      // GIVEN caller-owned collections used to create an override.
      const color = Color(0xFF1B6155);
      final colors = {NevoAlpinaColorRole.actionPrimary: color};
      final fallback = ['System Fallback'];
      final overrides = NevoAlpinaThemeOverrides(
        colors: colors,
        fontFamilyFallback: fallback,
      );

      // WHEN the caller changes the original collections.
      colors.clear();
      fallback.clear();
      final data = NevoAlpinaThemeData.light().applyOverrides(overrides);

      // THEN the override and the resolved theme use the original values.
      expect(data.colors[NevoAlpinaColorRole.actionPrimary], color);
      expect(data.typography.fontFamilyFallback, ['System Fallback']);
      expect(overrides.colors.clear, throwsUnsupportedError);
      expect(overrides.fontFamilyFallback!.clear, throwsUnsupportedError);
    });

    testWidgets('SCENARIO: read the light fallback with no theme ancestor', (
      tester,
    ) async {
      // GIVEN a consumer with default accessibility settings and no theme scope.
      late NevoAlpinaThemeData theme;
      late NevoAlpinaAccessibilityPreferences preferences;

      // WHEN the consumer reads the theme and preferences.
      await tester.pumpWidget(
        Builder(
          builder: (context) {
            theme = NevoAlpinaTheme.of(context);
            preferences = NevoAlpinaTheme.accessibilityOf(context);
            return const SizedBox.shrink();
          },
        ),
      );

      // THEN it receives the light defaults and no active preferences.
      expect(
        theme.colors[NevoAlpinaColorRole.surfacePanel],
        const Color(0xFFF6F8FC),
      );
      expect(preferences.highContrast, isFalse);
      expect(preferences.reduceTransparency, isFalse);
      expect(preferences.reduceMotion, isFalse);
    });

    testWidgets(
      'SCENARIO: update descendants when the effective theme changes',
      (tester) async {
        // GIVEN a consumer subscribed to the supplied theme.
        final base = NevoAlpinaThemeData.light();
        late Color action;
        final consumer = Builder(
          builder: (context) {
            action = NevoAlpinaTheme.of(context)
                .colors[NevoAlpinaColorRole.actionPrimary];
            return const SizedBox.shrink();
          },
        );
        await tester.pumpWidget(NevoAlpinaTheme(data: base, child: consumer));
        expect(action, const Color(0xFF075FD0));

        // WHEN the host updates the data and keeps the same child.
        const updatedColor = Color(0xFF1B6155);
        await tester.pumpWidget(
          NevoAlpinaTheme(
            data: base.applyOverrides(
              NevoAlpinaThemeOverrides(
                colors: const {NevoAlpinaColorRole.actionPrimary: updatedColor},
              ),
            ),
            child: consumer,
          ),
        );

        // THEN the subscribed consumer sees the updated value.
        expect(action, updatedColor);
      },
    );

    testWidgets('SCENARIO: react to host preference changes alone', (
      tester,
    ) async {
      // GIVEN a subscribed consumer with no active platform requests.
      final data = NevoAlpinaThemeData.light();
      late NevoAlpinaAccessibilityPreferences preferences;
      final consumer = Builder(
        builder: (context) {
          preferences = NevoAlpinaTheme.accessibilityOf(context);
          return const SizedBox.shrink();
        },
      );
      await tester.pumpWidget(NevoAlpinaTheme(data: data, child: consumer));
      expect(preferences.highContrast, isFalse);
      expect(preferences.reduceMotion, isFalse);

      // WHEN the host changes preferences with the same theme and child.
      await tester.pumpWidget(
        NevoAlpinaTheme(
          data: data,
          accessibilityPreferences: const NevoAlpinaAccessibilityPreferences(
            highContrast: true,
            reduceMotion: true,
          ),
          child: consumer,
        ),
      );

      // THEN the consumer receives the host requests.
      expect(preferences.highContrast, isTrue);
      expect(preferences.reduceMotion, isTrue);
      expect(preferences.reduceTransparency, isFalse);
    });

    testWidgets('SCENARIO: combine host and platform accessibility requests', (
      tester,
    ) async {
      // GIVEN a host requesting reduced transparency.
      final base = NevoAlpinaThemeData.light();
      late NevoAlpinaAccessibilityPreferences preferences;
      final consumer = NevoAlpinaTheme(
        data: base,
        accessibilityPreferences: const NevoAlpinaAccessibilityPreferences(
          reduceTransparency: true,
        ),
        child: Builder(
          builder: (context) {
            preferences = NevoAlpinaTheme.accessibilityOf(context);
            return const SizedBox.shrink();
          },
        ),
      );

      // WHEN the environment requests contrast and disables animations.
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(
            highContrast: true,
            disableAnimations: true,
          ),
          child: consumer,
        ),
      );

      // THEN all active requests are reflected in the consumer.
      expect(preferences.highContrast, isTrue);
      expect(preferences.reduceTransparency, isTrue);
      expect(preferences.reduceMotion, isTrue);

      // WHEN the environment supplies just the reduce-motion flag.
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(reduceMotion: true),
          child: consumer,
        ),
      );

      // THEN motion stays reduced and the other flags reflect their sources.
      expect(preferences.highContrast, isFalse);
      expect(preferences.reduceTransparency, isTrue);
      expect(preferences.reduceMotion, isTrue);
    });
  });
}
