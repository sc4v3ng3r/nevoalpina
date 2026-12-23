// Use the SDK-only Material host used by the samples.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

import '../../example/lib/main.dart';

void main() {
  for (final portuguese in [true, false]) {
    for (final size in [const Size(984, 688), const Size(480, 320)]) {
      for (final scale in [1.0, 1.5]) {
        testWidgets(
          'T025 SCENARIO: both samples at $size, $scale, pt=$portuguese',
          (tester) async {
            // GIVEN the isolated sample host at the requested window and text size.
            await tester.binding.setSurfaceSize(size);
            addTearDown(() => tester.binding.setSurfaceSize(null));
            await tester.pumpWidget(
              NevoAlpinaSampleApp(
                portuguese: portuguese,
                textScaler: TextScaler.linear(scale),
              ),
            );
            await tester.pumpAndSettle();

            // WHEN inspecting the controls screen.
            for (final type in [
              NevoAlpinaNavigationItem,
              NevoAlpinaTextField,
              NevoAlpinaSelect<int>,
              NevoAlpinaSwitch,
              NevoAlpinaSwatch,
              NevoAlpinaSlider,
              NevoAlpinaButton,
              NevoAlpinaStatusIndicator,
            ]) {
              expect(find.byType(type), findsWidgets);
            }
            final palette = find.byType(NevoAlpinaColorPalette<String>);
            expect(
              tester
                  .widget<NevoAlpinaColorPalette<String>>(palette)
                  .options
                  .first
                  .value,
              'mint',
            );
            final destination = portuguese ? 'Composições' : 'Compositions';
            await tester.sendKeyEvent(LogicalKeyboardKey.tab);
            await tester.sendKeyEvent(LogicalKeyboardKey.tab);
            await tester.sendKeyEvent(LogicalKeyboardKey.enter);
            await tester.pumpAndSettle();

            // THEN the second screen demonstrates every composition and its own palette.
            for (final type in [
              NevoAlpinaSliderAdjustment,
              NevoAlpinaActionBar,
              NevoAlpinaControlGroup,
              NevoAlpinaFeedbackDialog,
              NevoAlpinaContentPreview,
            ]) {
              expect(find.byType(type), findsWidgets, reason: destination);
            }
            expect(
              tester
                  .widget<NevoAlpinaColorPalette<String>>(palette)
                  .options
                  .first
                  .value,
              'clear',
            );
            final warning = find.text(
              portuguese ? 'Ver aviso' : 'View warning',
            );
            await tester.ensureVisible(warning);
            await tester.pumpAndSettle();
            await tester.tap(warning);
            await tester.pumpAndSettle();
            expect(
              find.semantics.byLabel(
                portuguese ? 'Conexão indisponível' : 'Connection unavailable',
              ),
              findsOneWidget,
            );
            await tester.sendKeyEvent(LogicalKeyboardKey.escape);
            await tester.pumpAndSettle();
            expect(find.byType(Dialog), findsNothing);
            final warningNode = find.semantics.byLabel(
              portuguese ? 'Ver aviso' : 'View warning',
            );
            expect(
              warningNode
                  .evaluate()
                  .single
                  .getSemanticsData()
                  .flagsCollection
                  .isFocused
                  .toBoolOrNull(),
              isTrue,
            );

            // WHEN reaching the final action by Tab alone.
            final confirm = find.semantics.byLabel(
              portuguese ? 'Confirmar' : 'Confirm',
            );
            bool focused() => confirm.evaluate().any(
              (node) =>
                  node
                      .getSemanticsData()
                      .flagsCollection
                      .isFocused
                      .toBoolOrNull() ==
                  true,
            );
            for (var i = 0; i < 6 && !focused(); i++) {
              await tester.sendKeyEvent(LogicalKeyboardKey.tab);
              await tester.pumpAndSettle();
            }
            // THEN the action scrolls into view and can be used from the keyboard.
            expect(focused(), isTrue);
            expect(
              find.text(portuguese ? 'Confirmar' : 'Confirm').hitTestable(),
              findsOneWidget,
            );
            await tester.sendKeyEvent(LogicalKeyboardKey.space);
            await tester.pumpAndSettle();
            expect(
              find.text(portuguese ? 'Prévia confirmada' : 'Preview confirmed'),
              findsOneWidget,
            );
            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  }
}
