import 'dart:ui' show SemanticsRole;

// Keep the host on the same SDK-only Material API as the library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

void main() {
  testWidgets(
    'T020 SCENARIO: controlled alert traps focus and keeps the live theme',
    (tester) async {
      // GIVEN a trigger, an alternative target and a controlled overlay.
      final trigger = FocusNode();
      final alternative = FocusNode();
      addTearDown(trigger.dispose);
      addTearDown(alternative.dispose);
      var requests = 0;
      var taps = 0;
      const accent = Color(0xFF154529);
      Widget host({
        bool open = false,
        bool changed = false,
        bool mounted = true,
        bool enabled = true,
      }) => MaterialApp(
        home: Material(
          child: Column(
            children: [
              NevoAlpinaButton(
                label: 'Back',
                focusNode: alternative,
                onPressed: () => taps++,
              ),
              if (mounted)
                NevoAlpinaTheme.region(
                  overrides: changed
                      ? NevoAlpinaThemeOverrides(
                          colors: const {
                            NevoAlpinaColorRole.actionPrimary: accent,
                          },
                        )
                      : null,
                  child: NevoAlpinaFeedbackDialog(
                    open: open,
                    title: enabled ? 'Failed' : 'Attention',
                    message: enabled ? 'Check the address' : 'Try later',
                    guidance: enabled ? 'Change it and retry' : null,
                    actionLabel: 'Close',
                    triggerFocusNode: trigger,
                    fallbackFocusNode: alternative,
                    onClose: () => requests++,
                    child: NevoAlpinaButton(
                      label: 'Open',
                      focusNode: trigger,
                      onPressed: enabled ? () => taps++ : null,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
      Future<void> show(Widget view) async {
        await tester.pumpWidget(view);
        await tester.pumpAndSettle();
      }

      await show(host());
      trigger.requestFocus();
      await tester.pumpAndSettle();

      // WHEN opened and traversed in both directions.
      await show(host(open: true));
      final close = find.widgetWithText(NevoAlpinaButton, 'Close');
      final surface = find.byType(Dialog);
      expect(
        tester.widget<Dialog>(surface).semanticsRole,
        SemanticsRole.alertDialog,
      );

      expect(find.semantics.byLabel('Failed'), findsOneWidget);
      expect(find.semantics.byLabel('Back'), findsNothing);
      expect(find.text('Change it and retry'), findsOneWidget);
      final id = tester.getSemantics(close).id;
      void expectFocus() => expect(
        tester
            .getSemantics(close)
            .getSemanticsData()
            .flagsCollection
            .isFocused
            .toBoolOrNull(),
        isTrue,
      );
      expectFocus();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expectFocus();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();
      expectFocus();
      await tester.tapAt(tester.getCenter(find.text('Back')));
      expect(taps, 0);
      await show(host(open: true, changed: true));
      // THEN the same modal follows the new theme without a new opening.
      expect(tester.getSemantics(close).id, id);
      final box = tester.widget<DecoratedBox>(
        find.descendant(of: close, matching: find.byType(DecoratedBox)).first,
      );
      expect((box.decoration as BoxDecoration).color, accent);
      expect(requests, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.tap(close);
      expect(requests, 1);
      expect(surface, findsOneWidget);
      await show(host());
      expect(surface, findsNothing);
      expect(trigger.hasPrimaryFocus, isTrue);

      // WHEN the trigger is unavailable, THEN the alternative receives focus.
      await show(host(open: true, enabled: false));
      expect(find.text('Try later'), findsOneWidget);
      await tester.tap(close);
      expect(requests, 2);
      await show(host(enabled: false));
      expect(alternative.hasPrimaryFocus, isTrue);
      // WHEN the anchor leaves while open, THEN its overlay is removed safely.
      await show(host(open: true));
      await show(host(mounted: false));
      expect(surface, findsNothing);
      expect(alternative.hasPrimaryFocus, isTrue);
      expect(requests, 2);
    },
  );

  testWidgets(
    'T020 SCENARIO: passive content passes taps and exposes readable text',
    (tester) async {
      // GIVEN a focusable child over another target.
      final node = FocusNode();
      addTearDown(node.dispose);
      var taps = 0;
      for (final (opacity, label) in [(0.0, 'Clear'), (1.0, 'Solid')]) {
        // WHEN changing only the backdrop opacity and supplied content.
        await tester.pumpWidget(
          MaterialApp(
            home: Center(
              child: Stack(
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => taps++,
                    child: const SizedBox(width: 180, height: 100),
                  ),
                  NevoAlpinaContentPreview(
                    backgroundColor: Colors.black,
                    backgroundOpacity: opacity,
                    child: Focus(
                      focusNode: node,
                      child: GestureDetector(
                        onTap: () => fail('Intercepted'),
                        child: Text(label),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
        // THEN the child stays readable, noninteractive and outside focus traversal.
        final preview = find.byType(NevoAlpinaContentPreview);
        final background = tester.widget<ColoredBox>(
          find.descendant(of: preview, matching: find.byType(ColoredBox)).first,
        );
        expect(background.color.a, opacity);
        expect(
          find.descendant(of: preview, matching: find.byType(Opacity)),
          findsNothing,
        );
        expect(find.semantics.byLabel(label), findsOneWidget);
        expect(node.canRequestFocus, isFalse);
        await tester.tapAt(tester.getCenter(find.text(label)));
      }
      expect(taps, 2);
    },
  );

  test('T020 SCENARIO: reject invalid background opacity', () {
    // GIVEN invalid alpha WHEN constructing a preview THEN fail explicitly.
    for (final opacity in [-0.1, 1.1, double.nan, double.infinity]) {
      expect(
        () => NevoAlpinaContentPreview(
          backgroundColor: Colors.black,
          backgroundOpacity: opacity,
          child: const Text('A'),
        ),
        throwsArgumentError,
      );
    }
  });
}
