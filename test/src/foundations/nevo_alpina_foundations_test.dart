import 'package:flutter/foundation.dart';
// Compare against the SDK's platform font selection used by the library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' show Typography;
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

void main() {
  test('T008 SCENARIO: Light colors follow the catalog', () {
    // GIVEN the light palette and the catalog's semantic colors.
    const colors = NevoAlpinaColors.light();
    const expected = {
      NevoAlpinaColorRole.surfacePanel: Color(0xFFF6F8FC),
      NevoAlpinaColorRole.surfaceGroup: Color(0xFFFFFFFF),
      NevoAlpinaColorRole.surfaceField: Color(0xFFFBFCFE),
      NevoAlpinaColorRole.surfaceDisabled: Color(0xFFE9EDF3),
      NevoAlpinaColorRole.surfaceHover: Color(0xFFE7EFFC),
      NevoAlpinaColorRole.surfacePressed: Color(0xFFE1E9F7),
      NevoAlpinaColorRole.surfaceBackdrop: Color(0xFF0B1C3A),
      NevoAlpinaColorRole.textPrimary: Color(0xFF192331),
      NevoAlpinaColorRole.textSecondary: Color(0xFF515D70),
      NevoAlpinaColorRole.textInverse: Color(0xFFFFFFFF),
      NevoAlpinaColorRole.iconDefault: Color(0xFF515D70),
      NevoAlpinaColorRole.borderDivider: Color(0xFFD6DBE4),
      NevoAlpinaColorRole.borderControl: Color(0xFF687385),
      NevoAlpinaColorRole.actionPrimary: Color(0xFF075FD0),
      NevoAlpinaColorRole.actionHover: Color(0xFF0E56BA),
      NevoAlpinaColorRole.actionPressed: Color(0xFF124EAA),
      NevoAlpinaColorRole.focusRing: Color(0xFF075FD0),
      NevoAlpinaColorRole.selectionText: Color(0xFF124EAA),
      NevoAlpinaColorRole.feedbackSuccess: Color(0xFF146437),
      NevoAlpinaColorRole.feedbackWarning: Color(0xFF8C5E08),
      NevoAlpinaColorRole.feedbackError: Color(0xFF9C252D),
      NevoAlpinaColorRole.feedbackInfo: Color(0xFF124EAA),
      NevoAlpinaColorRole.feedbackSuccessBackground: Color(0xFFE6F4EC),
      NevoAlpinaColorRole.feedbackErrorBackground: Color(0xFFFCE9E9),
    };

    // WHEN resolving the palette by semantic role.
    final resolved = {
      for (final role in NevoAlpinaColorRole.values) role: colors[role],
    };

    // THEN each role resolves to its reference value.
    expect(resolved, expected);
  });

  test('T008 SCENARIO: Action and focus colors override independently', () {
    // GIVEN a palette with a shared blue default for action and focus.
    const light = NevoAlpinaColors.light();
    const action = NevoAlpinaColorRole.actionPrimary;
    const focus = NevoAlpinaColorRole.focusRing;
    const green = Color(0xFF146437);
    const red = Color(0xFF9C252D);
    expect(light[action], light[focus]);

    // WHEN overriding action first, then focus.
    final input = {action: green};
    final actionOverride = light.copyWith(input);
    final bothOverrides = actionOverride.copyWith({focus: red});
    input[action] = red;

    // THEN each palette keeps its independent values.
    expect(actionOverride[action], green);
    expect(actionOverride[focus], light[focus]);
    expect(bothOverrides[action], green);
    expect(bothOverrides[focus], red);
    expect(light[action], const Color(0xFF075FD0));
  });

  test('T008 SCENARIO: The nine text styles use platform fonts', () {
    // GIVEN the macOS font family and the catalog's nine text roles.
    const platform = TargetPlatform.macOS;
    final base = Typography.material2021(platform: platform).black.bodyMedium!;
    const expected = {
      NevoAlpinaTextRole.display: (32.0, 40.0, FontWeight.w700),
      NevoAlpinaTextRole.title: (21.0, 26.0, FontWeight.w700),
      NevoAlpinaTextRole.heading: (16.0, 20.0, FontWeight.w600),
      NevoAlpinaTextRole.label: (15.0, 20.0, FontWeight.w500),
      NevoAlpinaTextRole.action: (14.0, 20.0, FontWeight.w600),
      NevoAlpinaTextRole.body: (14.0, 20.0, FontWeight.w400),
      NevoAlpinaTextRole.status: (13.0, 18.0, FontWeight.w600),
      NevoAlpinaTextRole.help: (13.0, 18.0, FontWeight.w400),
      NevoAlpinaTextRole.caption: (12.0, 15.0, FontWeight.w400),
    };

    // WHEN resolving the design system's platform typography.
    final typography = NevoAlpinaTypography.platform(platform: platform);

    // THEN the SDK supplies the fonts and the catalog supplies the metrics.
    expect(NevoAlpinaTextRole.values, unorderedEquals(expected.keys));
    for (final MapEntry(key: role, value: (size, lineHeight, weight))
        in expected.entries) {
      final style = typography[role];
      expect(style.fontFamily, base.fontFamily, reason: role.name);
      expect(
        style.fontFamilyFallback,
        base.fontFamilyFallback,
        reason: role.name,
      );
      expect(style.fontSize, size, reason: role.name);
      expect(
        style.height,
        closeTo(lineHeight / size, 0.0001),
        reason: role.name,
      );
      expect(style.fontWeight, weight, reason: role.name);
      expect(style.letterSpacing, 0, reason: role.name);
    }
  });

  test('T008 SCENARIO: Preserve an ordered SDK font fallback list', () {
    // GIVEN an SDK text theme that supplies multiple fallback families.
    const platform = TargetPlatform.linux;
    final base = Typography.material2021(platform: platform).black.bodyMedium!;

    // WHEN changing the shared family without replacing the fallback.
    final theme = NevoAlpinaThemeData.light(platform: platform)
        .applyOverrides(NevoAlpinaThemeOverrides(fontFamily: 'Review Sans'));

    // THEN the SDK fallback order survives the family change for every role.
    expect(theme.typography.fontFamilyFallback, base.fontFamilyFallback);
    for (final role in NevoAlpinaTextRole.values) {
      expect(theme.typography[role].fontFamily, 'Review Sans');
      expect(
        theme.typography[role].fontFamilyFallback,
        base.fontFamilyFallback,
      );
    }
  });

  test('T008 SCENARIO: Typography merges supplied attributes only', () {
    // GIVEN the platform styles and separate adjustments for a text role and fonts.
    final light = NevoAlpinaTypography.platform();
    const title = NevoAlpinaTextRole.title;
    const body = NevoAlpinaTextRole.body;
    final fallbacks = ['Fallback A'];

    // WHEN applying two partial adjustments and mutating the original input.
    final outer = light.copyWith(
      fontFamilyFallback: fallbacks,
      styles: {title: const TextStyle(letterSpacing: 1)},
    );
    final inner = outer.copyWith(
      fontFamily: 'Review Sans',
      styles: {title: const TextStyle(fontSize: 24, inherit: false)},
    );
    fallbacks.clear();

    // THEN each attribute comes from the closest value supplied.
    expect(inner.fontFamily, 'Review Sans');
    expect(inner.fontFamilyFallback, ['Fallback A']);
    expect(inner[title].fontFamily, 'Review Sans');
    expect(inner[title].fontSize, 24);
    expect(inner[title].letterSpacing, 1);
    expect(inner[title].fontWeight, light[title].fontWeight);
    expect(inner[title].height, light[title].height);
    expect(inner[body].fontSize, light[body].fontSize);
    expect(inner.copyWith(fontFamilyFallback: []).fontFamilyFallback, isEmpty);
    expect(() => inner.fontFamilyFallback!.clear(), throwsUnsupportedError);
  });

  test('T008 SCENARIO: Light metrics follow the catalog', () {
    // GIVEN the light reference metrics.
    const metrics = NevoAlpinaMetrics.light();
    const expected = {
      NevoAlpinaMetric.spacingMicro: 4.0,
      NevoAlpinaMetric.spacingCompact: 8.0,
      NevoAlpinaMetric.spacingControl: 12.0,
      NevoAlpinaMetric.spacingGroup: 16.0,
      NevoAlpinaMetric.spacingSection: 24.0,
      NevoAlpinaMetric.spacingPanel: 32.0,
      NevoAlpinaMetric.radiusField: 8.0,
      NevoAlpinaMetric.radiusNavigation: 12.0,
      NevoAlpinaMetric.radiusGroup: 16.0,
      NevoAlpinaMetric.radiusDialog: 20.0,
      NevoAlpinaMetric.radiusRound: 9999.0,
      NevoAlpinaMetric.sizeGlyph: 16.0,
      NevoAlpinaMetric.sizeSwitch: 20.0,
      NevoAlpinaMetric.sizeSwatch: 22.0,
      NevoAlpinaMetric.sizeIcon: 24.0,
      NevoAlpinaMetric.sizeTarget: 32.0,
      NevoAlpinaMetric.sizeField: 34.0,
      NevoAlpinaMetric.sizeAction: 36.0,
      NevoAlpinaMetric.sizeNavigation: 42.0,
      NevoAlpinaMetric.sizeRow: 48.0,
      NevoAlpinaMetric.borderHairline: 1.0,
      NevoAlpinaMetric.borderFocus: 2.0,
    };

    // WHEN resolving each metric and adjusting a single spacing role.
    final resolved = {
      for (final role in NevoAlpinaMetric.values) role: metrics[role],
    };
    final overrides = {NevoAlpinaMetric.spacingGroup: 20.0};
    final adjusted = metrics.copyWith(overrides);
    overrides.clear();

    // THEN catalog roles stay intact and the adjustment remains local.
    expect(resolved, expected);
    expect(adjusted[NevoAlpinaMetric.spacingGroup], 20);
    expect(adjusted[NevoAlpinaMetric.radiusGroup], 16);
    expect(metrics[NevoAlpinaMetric.spacingGroup], 16);
  });

  test(
    'T008 SCENARIO: Effects resolve color alpha and opacity independently',
    () {
      // GIVEN the reference effects of the light theme.
      const effects = NevoAlpinaEffects.light();
      const shadows = {
        NevoAlpinaElevationRole.control: BoxShadow(
          color: Color(0x290B1C3A),
          offset: Offset(0, 2),
          blurRadius: 4,
        ),
        NevoAlpinaElevationRole.dialog: BoxShadow(
          color: Color(0x47192331),
          offset: Offset(0, 9),
          blurRadius: 24,
        ),
        NevoAlpinaElevationRole.menu: BoxShadow(
          color: Color(0x520B1C3A),
          offset: Offset(0, 10),
          blurRadius: 24,
        ),
      };

      // WHEN resolving each shadow and adjusting one surface opacity.
      final resolved = {
        for (final role in NevoAlpinaElevationRole.values)
          role: effects.elevation(role),
      };
      final adjusted = effects.copyWith(
        opacities: {NevoAlpinaOpacityRole.group: 1},
      );

      // THEN shadows and untouched opacity roles retain the reference values.
      expect(resolved, shadows);
      expect(
        adjusted.elevation(NevoAlpinaElevationRole.dialog),
        shadows[NevoAlpinaElevationRole.dialog],
      );
      expect(effects.opacity(NevoAlpinaOpacityRole.group), 0.81);
      expect(adjusted.opacity(NevoAlpinaOpacityRole.group), 1);
      expect(adjusted.opacity(NevoAlpinaOpacityRole.panel), 0.97);
    },
  );
}
