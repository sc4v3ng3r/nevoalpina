// Exercise the controls with the SDK's Material host.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

Widget _host(Widget child, {double width = 696, double scale = 1}) =>
    MaterialApp(
      home: Material(
        child: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: Center(
            child: SizedBox(
              width: width,
              child: SingleChildScrollView(child: child),
            ),
          ),
        ),
      ),
    );

void main() {
  testWidgets(
    'T007 SCENARIO: inline adjustment keeps its value and reflows when narrow',
    (tester) async {
      // GIVEN a disabled adjustment with inline guidance and a formatted unit.
      const adjustment = NevoAlpinaSliderAdjustment(
        label: 'Outline width',
        min: 0,
        max: 8,
        value: 2,
        unit: ' px',
        inline: true,
        disabledReason: 'Select a color to enable',
        onChanged: null,
      );
      await tester.pumpWidget(_host(adjustment));
      final label = find.text('Outline width');
      final reason = find.text('Select a color to enable');
      final value = find.text('2 px');
      final track = find.byType(Slider);
      expect(
        tester.getTopRight(label).dx,
        lessThan(tester.getTopLeft(track).dx),
      );
      expect(tester.getCenter(track).dy, tester.getCenter(value).dy);
      expect(tester.getCenter(label).dy, lessThan(tester.getCenter(reason).dy));

      // WHEN available width shrinks.
      await tester.pumpWidget(_host(adjustment, width: 180, scale: 1.5));

      // THEN the same value stays visible and the track moves to a lower line.
      expect(
        tester.getBottomLeft(reason).dy,
        lessThanOrEqualTo(tester.getTopLeft(track).dy),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('Outline width')).value,
        '2 px',
      );
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'T019 SCENARIO: adjust to both limits then preserve a blocked value',
    (tester) async {
      // GIVEN a divided range with a caller-owned value and focus node.
      final focus = FocusNode();
      addTearDown(focus.dispose);
      final changes = <double>[];
      var value = 0.0;
      Widget adjustment({bool locked = false}) => _host(
        StatefulBuilder(
          builder: (context, update) => NevoAlpinaSliderAdjustment(
            label: 'Delay',
            min: -1,
            max: 1,
            divisions: 2,
            value: value,
            unit: ' s',
            format: (number) => number.toStringAsFixed(1),
            focusNode: focus,
            disabledReason: locked ? 'Pause playback to adjust' : null,
            onChanged: locked
                ? null
                : (next) {
                    changes.add(next);
                    update(() => value = next);
                  },
          ),
        ),
      );
      await tester.pumpWidget(adjustment());
      focus.requestFocus();
      await tester.pumpAndSettle();

      // WHEN moving to each extreme by keyboard.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(find.text('-1.0 s'), findsOneWidget);
      for (var step = 0; step < 2; step++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
      }

      // THEN disabling the control retains the formatted value and reason.
      await tester.pumpWidget(adjustment(locked: true));
      await tester.pumpAndSettle();
      await tester.tapAt(
        tester.getTopLeft(find.byType(Slider)) + const Offset(20, 16),
      );
      await tester.pumpAndSettle();
      expect(changes, [-1, 0, 1]);
      expect(find.text('1.0 s'), findsOneWidget);
      expect(find.text('Pause playback to adjust'), findsOneWidget);
      expect(
        tester.getSemantics(find.bySemanticsLabel('Delay')).value,
        '1.0 s',
      );
    },
  );

  testWidgets('T019 SCENARIO: fixed adjustment wraps at increased text scale', (
    tester,
  ) async {
    // GIVEN a fixed percentage, a long label and a callback.
    final values = <double>[];
    final adjustment = NevoAlpinaSliderAdjustment(
      label: 'Background opacity',
      min: 24,
      max: 24,
      value: 24,
      unit: '%',
      onChanged: values.add,
      disabledReason: 'Fixed by template',
    );
    await tester.pumpWidget(_host(adjustment));
    expect(
      tester.getTopLeft(find.text('24%')).dy,
      tester.getTopLeft(find.text('Background opacity')).dy,
    );

    // WHEN scaling text and reducing width.
    await tester.pumpWidget(_host(adjustment, width: 190, scale: 1.5));
    await tester.tap(find.byType(Slider));
    await tester.pumpAndSettle();

    // THEN the value moves below the label and cannot be changed.
    expect(
      tester.getTopLeft(find.text('24%')).dy,
      greaterThan(tester.getTopLeft(find.text('Background opacity')).dy),
    );
    expect(find.text('Fixed by template'), findsOneWidget);
    expect(values, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'T019 SCENARIO: a failed operation keeps the draft and enables retry',
    (tester) async {
      // GIVEN a group showing an editable value and a pending primary action.
      final controller = TextEditingController(text: 'Vale');
      addTearDown(controller.dispose);
      final focus = FocusNode();
      addTearDown(focus.dispose);
      var attempts = 0;
      Widget group({required bool pending}) => _host(
        NevoAlpinaControlGroup(
          label: 'Card',
          actions: NevoAlpinaActionBar(
            feedback: NevoAlpinaStatusIndicator(
              tone: pending
                  ? NevoAlpinaStatusTone.inProgress
                  : NevoAlpinaStatusTone.error,
              label: pending ? 'Saving' : 'Failed',
              message: pending ? null : 'Check your connection',
            ),
            primaryAction: NevoAlpinaButton(
              label: pending ? 'Save' : 'Retry',
              loadingLabel: pending ? 'Saving card' : null,
              onPressed: () => attempts++,
            ),
          ),
          children: [
            NevoAlpinaTextField(
              label: 'Name',
              controller: controller,
              focusNode: focus,
            ),
          ],
        ),
      );
      await tester.pumpWidget(group(pending: true));
      expect(find.text('Saving'), findsOneWidget);
      expect(find.byType(NevoAlpinaButton), findsOneWidget);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(attempts, 0);
      await tester.enterText(find.byType(TextField), 'Vale Verde');
      controller.selection = const TextSelection(
        baseOffset: 0,
        extentOffset: 4,
      );

      // WHEN the caller reports failure and allows retry.
      await tester.pumpWidget(group(pending: false));
      await tester.pumpAndSettle();

      // THEN the editor keeps its selection and focus until retry is requested.
      expect(find.text('Saving'), findsNothing);
      expect(find.text('Check your connection'), findsOneWidget);
      expect(controller.text, 'Vale Verde');
      expect(controller.selection.textInside(controller.text), 'Vale');
      expect(focus.hasFocus, isTrue);
      expect(attempts, 0);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(attempts, 1);
    },
  );

  testWidgets(
    'T019 SCENARIO: reflow preserves action order, group values and local theme',
    (tester) async {
      // GIVEN an untitled group with a confirmed value and two actions.
      final primary = FocusNode();
      final secondary = FocusNode();
      addTearDown(primary.dispose);
      addTearDown(secondary.dispose);
      final actions = <String>[];
      final controller = TextEditingController(text: 'Short');
      addTearDown(controller.dispose);
      const color = Color(0xFF12624B);
      final group = NevoAlpinaControlGroup(
        overrides: NevoAlpinaThemeOverrides(
          colors: const {NevoAlpinaColorRole.actionPrimary: color},
        ),
        status: const NevoAlpinaStatusIndicator(
          tone: NevoAlpinaStatusTone.success,
          label: 'Ready',
        ),
        actions: NevoAlpinaActionBar(
          secondaryAction: NevoAlpinaButton(
            label: 'Restore',
            hierarchy: NevoAlpinaButtonHierarchy.secondary,
            focusNode: secondary,
            onPressed: () => actions.add('restore'),
          ),
          primaryAction: NevoAlpinaButton(
            label: 'Confirm',
            focusNode: primary,
            onPressed: () => actions.add('confirm'),
          ),
        ),
        children: [
          NevoAlpinaTextField(
            label: 'Format',
            controller: controller,
            readOnly: true,
          ),
          const Text('Preview'),
        ],
      );
      await tester.pumpWidget(_host(group));
      final restore = find.text('Restore');
      final confirm = find.text('Confirm');
      expect(tester.getTopLeft(restore).dy, tester.getTopLeft(confirm).dy);
      expect(
        tester.getTopLeft(restore).dx,
        lessThan(tester.getTopLeft(confirm).dx),
      );
      expect(
        NevoAlpinaTheme.of(tester.element(confirm))
            .colors[NevoAlpinaColorRole.actionPrimary],
        color,
      );
      secondary.requestFocus();
      await tester.pumpAndSettle();

      // WHEN the space shrinks and text grows.
      await tester.pumpWidget(_host(group, width: 220, scale: 1.5));
      await tester.pumpAndSettle();

      // THEN the focused action stays first and Tab reaches confirmation.
      expect(tester.takeException(), isNull);
      expect(
        tester.getTopLeft(restore).dy,
        lessThan(tester.getTopLeft(confirm).dy),
      );
      expect(secondary.hasFocus, isTrue);
      expect(find.bySemanticsLabel('Short'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('Preview')).dy,
        greaterThan(tester.getBottomLeft(find.text('Short')).dy),
      );
      expect(find.text('Ready'), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expect(primary.hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(actions, ['restore', 'confirm']);
    },
  );
}
