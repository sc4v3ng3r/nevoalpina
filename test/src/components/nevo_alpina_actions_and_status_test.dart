import 'dart:ui' show SemanticsAction;

import 'package:flutter/gestures.dart';
// Match the SDK-only Material host of the design system.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

Widget _host(Widget child) => MaterialApp(home: Center(child: child));

BoxDecoration _surface(WidgetTester tester, Finder control) {
  final box = find
      .descendant(of: control, matching: find.byType(DecoratedBox))
      .first;
  return tester.widget<DecoratedBox>(box).decoration as BoxDecoration;
}

Future<void> _exercisePointer(
  WidgetTester tester,
  Finder control,
  Color hover,
  Color pressed, {
  required bool pressedShadow,
}) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await mouse.addPointer();
  final center = tester.getCenter(control);
  await mouse.moveTo(center);
  await tester.pump();
  expect(_surface(tester, control).color, hover);
  await mouse.down(center);
  await tester.pump(kPressTimeout);
  await tester.pump();
  expect(_surface(tester, control).color, pressed);
  expect(
    _surface(tester, control).boxShadow,
    pressedShadow ? isNotEmpty : isNull,
  );
  // A cancelled press returns to hover without emitting an activation.
  await mouse.cancel();
  await tester.pump();
  expect(_surface(tester, control).color, hover);
  await mouse.down(center);
  await mouse.up();
  await mouse.removePointer();
  await tester.pump();
}

void main() {
  testWidgets(
    'T014 SCENARIO: distributed actions keep order and button width when busy',
    (tester) async {
      const badge = Key('leading');
      final restore = FocusNode();
      final confirm = FocusNode();
      addTearDown(restore.dispose);
      addTearDown(confirm.dispose);
      bool loading = false;
      Future<void> show(double width) => tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SizedBox(
              width: width,
              child: NevoAlpinaActionBar(
                distributed: true,
                passiveFeedback: const Text('Estado'),
                secondaryAction: NevoAlpinaButton(
                  label: 'Restaurar',
                  onPressed: () {},
                  focusNode: restore,
                  leading: const SizedBox(key: badge, width: 12, height: 12),
                ),
                primaryAction: NevoAlpinaButton(
                  label: 'Confirmar',
                  onPressed: () {},
                  focusNode: confirm,
                  loadingLabel: loading ? 'Salvando' : null,
                ),
              ),
            ),
          ),
        ),
      );

      await show(700);
      final first = find.widgetWithText(NevoAlpinaButton, 'Restaurar');
      final last = find.widgetWithText(NevoAlpinaButton, 'Confirmar');
      expect(find.byKey(badge), findsOneWidget);
      expect(tester.getTopLeft(first).dx, 50);
      expect(tester.getTopRight(last).dx, 750);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(restore.hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(confirm.hasFocus, isTrue);
      final originalWidth = tester.getSize(last).width;
      loading = true;
      await show(700);
      expect(tester.getSize(last).width, originalWidth);

      await show(220);
      expect(
        tester.getTopLeft(last).dy,
        greaterThan(tester.getTopLeft(first).dy),
      );
      expect(tester.takeException(), isNull);
    },
  );

  const colors = NevoAlpinaColors.light();
  for (final hierarchy in NevoAlpinaButtonHierarchy.values) {
    testWidgets(
      'T009 SCENARIO: $hierarchy action reacts to mouse and keyboard',
      (tester) async {
        // GIVEN a focusable action in its resting state.
        final primary = hierarchy == NevoAlpinaButtonHierarchy.primary;
        final button = find.byType(NevoAlpinaButton);
        var calls = 0;
        await tester.pumpWidget(
          _host(
            NevoAlpinaButton(
              hierarchy: hierarchy,
              label: 'Save',
              onPressed: () => calls++,
            ),
          ),
        );
        final resting = _surface(tester, button);
        expect(
          resting.color,
          colors[primary
              ? NevoAlpinaColorRole.actionPrimary
              : NevoAlpinaColorRole.surfaceGroup],
        );
        expect(resting.boxShadow, isNotEmpty);
        expect(tester.getSize(button).height, 36);
        expect(
          tester
              .getSemantics(button)
              .getSemanticsData()
              .flagsCollection
              .isButton,
          isTrue,
        );

        // WHEN hovering, pressing, releasing and moving focus to the button.
        await _exercisePointer(
          tester,
          button,
          colors[primary
              ? NevoAlpinaColorRole.actionHover
              : NevoAlpinaColorRole.surfaceHover],
          colors[primary
              ? NevoAlpinaColorRole.actionPressed
              : NevoAlpinaColorRole.surfacePressed],
          pressedShadow: false,
        );
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pumpAndSettle();

        // THEN focus is distinct and activation fires exactly once per gesture.
        expect(calls, 1);
        final border = _surface(tester, button).border! as Border;
        expect(border.top.width, 2);
        expect(border.top.color, colors[NevoAlpinaColorRole.surfaceBackdrop]);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.sendKeyDownEvent(LogicalKeyboardKey.space);
        await tester.sendKeyRepeatEvent(LogicalKeyboardKey.space);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.space);
        expect(calls, 3);

        // WHEN the host removes the callback, THEN activation is unavailable.
        await tester.pumpWidget(
          _host(
            NevoAlpinaButton(
              hierarchy: hierarchy,
              label: 'Save',
              onPressed: null,
            ),
          ),
        );
        await tester.tap(button);
        await tester.sendKeyEvent(LogicalKeyboardKey.space);
        expect(
          _surface(tester, button).color,
          colors[NevoAlpinaColorRole.surfaceDisabled],
        );
        expect(
          tester
              .getSemantics(button)
              .getSemanticsData()
              .hasAction(SemanticsAction.tap),
          isFalse,
        );
        expect(calls, 3);
      },
    );
  }

  testWidgets(
    'T009 SCENARIO: waiting locks only the busy action and keeps its width',
    (tester) async {
      // GIVEN two independent actions.
      var saves = 0;
      var cancels = 0;
      Widget actions({String? loadingLabel}) => _host(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            NevoAlpinaButton(
              label: 'Save',
              onPressed: () => saves++,
              loadingLabel: loadingLabel,
            ),
            NevoAlpinaButton(label: 'Cancel', onPressed: () => cancels++),
          ],
        ),
      );
      await tester.pumpWidget(actions());
      final save = find.byType(NevoAlpinaButton).first;
      final size = tester.getSize(save);
      await tester.tap(save);

      // WHEN the host signals a pending request.
      await tester.pumpWidget(actions(loadingLabel: 'Saving changes'));
      await tester.tap(save);
      await tester.tap(find.text('Cancel'));
      final data = tester.getSemantics(save).getSemanticsData();

      // THEN progress has a single accessible name, stable size and no action.
      expect(tester.getSize(save), size);
      expect(find.byIcon(Icons.hourglass_top), findsOneWidget);
      expect(data.label, 'Saving changes');
      expect(data.hasAction(SemanticsAction.tap), isFalse);
      expect(saves, 1);
      expect(cancels, 1);
    },
  );

  for (final selected in [false, true]) {
    testWidgets(
      'T009 SCENARIO: navigation selection $selected survives focus and activation',
      (tester) async {
        // GIVEN a controlled item with optional decorative icon.
        var calls = 0;
        final item = find.byType(NevoAlpinaNavigationItem);
        await tester.pumpWidget(
          _host(
            SizedBox(
              width: 192,
              child: NevoAlpinaNavigationItem(
                label: 'Section',
                icon: Icons.settings,
                selected: selected,
                onPressed: () => calls++,
              ),
            ),
          ),
        );
        expect(tester.getSize(item), const Size(192, 42));
        expect(
          _surface(tester, item).color,
          selected ? colors[NevoAlpinaColorRole.surfaceGroup] : null,
        );
        expect(
          find.byIcon(Icons.check),
          selected ? findsOneWidget : findsNothing,
        );

        // WHEN hovering, pressing and navigating with Tab.
        await _exercisePointer(
          tester,
          item,
          colors[NevoAlpinaColorRole.surfaceHover],
          colors[NevoAlpinaColorRole.surfacePressed],
          pressedShadow: selected,
        );
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pumpAndSettle();

        // THEN focus and selection are independent and only activation notifies.
        expect(calls, 1);
        final border = _surface(tester, item).border! as Border;
        expect(border.top.color, colors[NevoAlpinaColorRole.focusRing]);
        expect(border.top.width, 2);
        final data = tester.getSemantics(item).getSemanticsData();
        expect(data.label, 'Section');
        expect(data.flagsCollection.isSelected.toBoolOrNull(), selected);
        await tester.sendKeyEvent(LogicalKeyboardKey.space);
        expect(calls, 2);
        expect(
          find.byIcon(Icons.check),
          selected ? findsOneWidget : findsNothing,
        );
      },
    );
  }

  testWidgets(
    'T009 SCENARIO: one stable live region reflects meaningful transitions',
    (tester) async {
      // GIVEN all four passive presentations and distinct visual cues.
      const states = [
        (
          NevoAlpinaStatusTone.neutral,
          'Idle',
          Icons.info_outline,
          NevoAlpinaColorRole.surfaceDisabled,
        ),
        (
          NevoAlpinaStatusTone.inProgress,
          'Sending',
          Icons.hourglass_top,
          NevoAlpinaColorRole.surfaceHover,
        ),
        (
          NevoAlpinaStatusTone.success,
          'Sent',
          Icons.check_circle_outline,
          NevoAlpinaColorRole.feedbackSuccessBackground,
        ),
        (
          NevoAlpinaStatusTone.error,
          'Failed',
          Icons.error_outline,
          NevoAlpinaColorRole.feedbackErrorBackground,
        ),
      ];
      final indicator = find.byType(NevoAlpinaStatusIndicator);
      int? nodeId;
      await tester.pumpWidget(_host(const SizedBox.shrink()));
      await tester.pumpAndSettle();
      final owner = tester.binding.renderViews.single.owner!.semanticsOwner!;
      var updates = 0;
      void trackUpdate() => updates++;
      owner.addListener(trackUpdate);
      addTearDown(() => owner.removeListener(trackUpdate));

      // WHEN changing the state and rebuilding each presentation unchanged.
      for (final (index, (tone, label, icon, background)) in states.indexed) {
        for (var build = 0; build < 2; build++) {
          await tester.pumpWidget(
            _host(
              NevoAlpinaStatusIndicator(
                tone: tone,
                label: label,
                message: 'Details',
              ),
            ),
          );
          expect(find.byIcon(icon), findsOneWidget);
          expect(_surface(tester, indicator).color, colors[background]);
          expect(find.bySemanticsLabel('$label\nDetails'), findsOneWidget);
          final node = tester.getSemantics(indicator);
          nodeId ??= node.id;
          expect(node.id, nodeId);
          final data = node.getSemanticsData();
          expect(data.flagsCollection.isLiveRegion, isTrue);
          expect(data.hasAction(SemanticsAction.tap), isFalse);
          expect(data.label, '$label\nDetails');
          expect(updates, index + 1);
        }
      }
      // THEN a single node represents each transition, with no duplicate labels.
      expect(updates, states.length);

      // WHEN only the guidance changes, THEN the same node updates once.
      await tester.pumpWidget(
        _host(
          const NevoAlpinaStatusIndicator(
            tone: NevoAlpinaStatusTone.error,
            label: 'Failed',
            message: 'Try again',
          ),
        ),
      );
      expect(tester.getSemantics(indicator).id, nodeId);
      expect(find.bySemanticsLabel('Failed\nTry again'), findsOneWidget);
      expect(updates, states.length + 1);
    },
  );
}
