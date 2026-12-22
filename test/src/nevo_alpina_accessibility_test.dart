import 'dart:ui' show SemanticsValidationResult;

// Use the same SDK-only Material host as the library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

double _contrast(Color ink, Color surface) {
  final foreground = Color.alphaBlend(ink, surface).computeLuminance();
  final background = surface.computeLuminance();
  return foreground >= background
      ? (foreground + 0.05) / (background + 0.05)
      : (background + 0.05) / (foreground + 0.05);
}

Widget _host(
  Widget child, {
  bool highContrast = false,
  bool reduceTransparency = false,
  bool reduceMotion = false,
}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(
      highContrast: highContrast,
      disableAnimations: reduceMotion,
    ),
    child: NevoAlpinaTheme(
      data: NevoAlpinaThemeData.light(),
      accessibilityPreferences: NevoAlpinaAccessibilityPreferences(
        reduceTransparency: reduceTransparency,
      ),
      child: Material(
        child: Center(child: SizedBox(width: 320, child: child)),
      ),
    ),
  ),
);

BoxDecoration _decoration(WidgetTester tester, Finder control) =>
    tester
            .widget<DecoratedBox>(
              find
                  .descendant(of: control, matching: find.byType(DecoratedBox))
                  .first,
            )
            .decoration
        as BoxDecoration;

void main() {
  testWidgets(
    'T007 SCENARIO: decorative icon keeps navigation selection and focus',
    (tester) async {
      // GIVEN a selected destination with a decorative icon and no check mark.
      final focus = FocusNode();
      addTearDown(focus.dispose);
      await tester.pumpWidget(
        _host(
          NevoAlpinaNavigationItem(
            label: 'Captions',
            leading: const Icon(Icons.subtitles, semanticLabel: 'Decoration'),
            selected: true,
            showSelectionMark: false,
            onPressed: () {},
            focusNode: focus,
          ),
        ),
      );
      final item = find.byType(NevoAlpinaNavigationItem);
      final semantics = find.bySemanticsLabel('Captions');
      expect(find.byIcon(Icons.subtitles), findsOneWidget);
      expect(find.byIcon(Icons.check), findsNothing);
      expect(find.bySemanticsLabel('Decoration'), findsNothing);
      expect(tester.getSemantics(semantics), isSemantics(isSelected: true));
      expect(_decoration(tester, item).border, isNull);

      // WHEN the destination receives keyboard focus.
      focus.requestFocus();
      await tester.pump();

      // THEN a distinct focus ring appears and the selection is unchanged.
      expect(_decoration(tester, item).border, isNotNull);
      expect(
        tester.getSemantics(semantics),
        isSemantics(isSelected: true, isFocused: true),
      );
    },
  );

  const colors = NevoAlpinaColors.light();

  testWidgets(
    'T028 SCENARIO: reading and control outlines contrast with the composite surface',
    (tester) async {
      // GIVEN a rendered control group layered over its panel and backdrop.
      final controller = TextEditingController(text: 'token=ready');
      addTearDown(controller.dispose);
      final theme = NevoAlpinaThemeData.light();
      final backdrop = colors[NevoAlpinaColorRole.surfaceBackdrop];
      final panel = Color.alphaBlend(
        colors[NevoAlpinaColorRole.surfacePanel].withValues(
          alpha: theme.effects.opacity(NevoAlpinaOpacityRole.panel),
        ),
        backdrop,
      );
      await tester.pumpWidget(
        _host(
          ColoredBox(
            color: backdrop,
            child: ColoredBox(
              color: colors[NevoAlpinaColorRole.surfacePanel].withValues(
                alpha: theme.effects.opacity(NevoAlpinaOpacityRole.panel),
              ),
              child: NevoAlpinaControlGroup(
                label: 'Connection',
                children: [
                  NevoAlpinaTextField(
                    label: 'Credentials',
                    controller: controller,
                  ),
                  NevoAlpinaButton(label: 'Connect', onPressed: () {}),
                ],
              ),
            ),
          ),
        ),
      );

      // WHEN reading the actual decoration and text colors.
      final group = _decoration(tester, find.byType(NevoAlpinaControlGroup));
      final composite = Color.alphaBlend(group.color!, panel);
      final label = tester.widget<Text>(find.text('Credentials')).style!.color!;
      final buttonColor = _decoration(
        tester,
        find.byType(NevoAlpinaButton),
      ).color!;
      final buttonInk = tester.widget<Text>(find.text('Connect')).style!.color!;
      final fieldBoxes = tester
          .widgetList<DecoratedBox>(
            find.descendant(
              of: find.byType(NevoAlpinaTextField),
              matching: find.byType(DecoratedBox),
            ),
          )
          .map((box) => box.decoration)
          .whereType<BoxDecoration>();
      final field = fieldBoxes.firstWhere(
        (box) => box.color == colors[NevoAlpinaColorRole.surfaceField],
      );
      final fieldBorder = (field.border! as Border).top.color;

      // THEN lettering and functional boundaries meet their thresholds.
      expect(group.color!.a, closeTo(0.81, 0.001));
      expect(composite, isNot(group.color));
      expect(_contrast(label, composite), greaterThanOrEqualTo(4.5));
      expect(
        _contrast(buttonInk, Color.alphaBlend(buttonColor, composite)),
        greaterThanOrEqualTo(4.5),
      );
      expect(_contrast(fieldBorder, composite), greaterThanOrEqualTo(3));
      expect(
        _contrast(fieldBorder, Color.alphaBlend(field.color!, composite)),
        greaterThanOrEqualTo(3),
      );
      expect(
        _contrast(colors[NevoAlpinaColorRole.feedbackWarning], composite),
        greaterThanOrEqualTo(4.5),
      );
    },
  );

  testWidgets(
    'T028 SCENARIO: high contrast and reduced transparency keep readable opaque controls',
    (tester) async {
      // GIVEN an editable field and optional host or environment preferences.
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      for (final (highContrast, reduceTransparency) in [
        (false, true),
        (true, false),
      ]) {
        // WHEN either source asks for stronger separation from the backdrop.
        await tester.pumpWidget(
          _host(
            NevoAlpinaControlGroup(
              children: [
                NevoAlpinaTextField(label: 'Name', controller: controller),
              ],
            ),
            highContrast: highContrast,
            reduceTransparency: reduceTransparency,
          ),
        );

        // THEN the group is opaque and high contrast reinforces the field outline.
        final group = _decoration(tester, find.byType(NevoAlpinaControlGroup));
        expect(group.color!.a, 1.0);
        if (highContrast) {
          final field = tester
              .widgetList<DecoratedBox>(
                find.descendant(
                  of: find.byType(NevoAlpinaTextField),
                  matching: find.byType(DecoratedBox),
                ),
              )
              .map((box) => box.decoration)
              .whereType<BoxDecoration>()
              .firstWhere(
                (box) => box.color == colors[NevoAlpinaColorRole.surfaceField],
              );
          final outline = (field.border! as Border).top;
          expect(outline.width, 2);
          expect(outline.color, colors[NevoAlpinaColorRole.textPrimary]);
          expect(
            _contrast(outline.color, group.color!),
            greaterThanOrEqualTo(3),
          );
        }
      }
    },
  );

  testWidgets(
    'T028 SCENARIO: keyboard focus and error remain distinct and readable',
    (tester) async {
      // GIVEN an invalid draft with visible recovery text.
      final controller = TextEditingController(text: 'bad');
      final focus = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focus.dispose);
      await tester.pumpWidget(
        _host(
          NevoAlpinaTextField(
            label: 'Address',
            error: 'Enter a valid address',
            controller: controller,
            focusNode: focus,
          ),
        ),
      );

      // WHEN the user enters the invalid field.
      focus.requestFocus();
      await tester.pump();

      // THEN focus and validation each retain a visible and readable signal.
      final boxes = tester
          .widgetList<DecoratedBox>(
            find.descendant(
              of: find.byType(NevoAlpinaTextField),
              matching: find.byType(DecoratedBox),
            ),
          )
          .map((box) => box.decoration)
          .whereType<BoxDecoration>();
      final borders = boxes
          .map((box) => box.border)
          .whereType<Border>()
          .map((border) => border.top);
      expect(
        borders,
        contains(
          BorderSide(width: 2, color: colors[NevoAlpinaColorRole.focusRing]),
        ),
      );
      expect(
        borders,
        contains(
          BorderSide(
            width: 2,
            color: colors[NevoAlpinaColorRole.feedbackError],
          ),
        ),
      );
      final error = tester
          .widget<Text>(find.text('Enter a valid address'))
          .style!
          .color!;
      expect(
        _contrast(error, colors[NevoAlpinaColorRole.surfaceGroup]),
        greaterThanOrEqualTo(4.5),
      );
      expect(controller.text, 'bad');
      final node = tester.getSemantics(find.byType(TextField));
      expect(
        node.getSemanticsData().validationResult,
        SemanticsValidationResult.invalid,
      );
    },
  );

  testWidgets(
    'T028 SCENARIO: progress and selection retain cues with reduced motion',
    (tester) async {
      // GIVEN active progress and a selected navigation destination.
      await tester.pumpWidget(
        _host(
          NevoAlpinaControlGroup(
            children: [
              NevoAlpinaNavigationItem(
                label: 'General',
                selected: true,
                onPressed: () {},
              ),
              const NevoAlpinaStatusIndicator(
                tone: NevoAlpinaStatusTone.inProgress,
                label: 'Saving',
              ),
            ],
          ),
          reduceMotion: true,
        ),
      );

      // WHEN the environment disables animation.
      final progress = find.byType(NevoAlpinaStatusIndicator);
      final selected = find.byType(NevoAlpinaNavigationItem);
      final progressBackground = _decoration(tester, progress).color!;
      final progressInk = tester
          .widget<Text>(find.text('Saving'))
          .style!
          .color!;
      final icon = tester.widget<Icon>(
        find.descendant(of: progress, matching: find.byType(Icon)),
      );
      expect(
        NevoAlpinaTheme.accessibilityOf(tester.element(progress)).reduceMotion,
        isTrue,
      );

      // THEN a static symbol, a live label and a visible selection remain.
      expect(icon.icon, Icons.hourglass_top);
      expect(
        _contrast(icon.color!, progressBackground),
        greaterThanOrEqualTo(3),
      );
      expect(
        _contrast(progressInk, progressBackground),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        tester
            .getSemantics(find.bySemanticsLabel('Saving'))
            .getSemanticsData()
            .flagsCollection
            .isLiveRegion,
        isTrue,
      );
      expect(
        find.descendant(of: selected, matching: find.byIcon(Icons.check)),
        findsOneWidget,
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('General')),
        isSemantics(isSelected: true),
      );
    },
  );
}
