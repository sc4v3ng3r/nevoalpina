import 'dart:ui' show SemanticsValidationResult;

import 'package:flutter/gestures.dart';
// Match the SDK-only Material host of the library.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

const _current = NevoAlpinaOption(value: 0, label: 'Offline', enabled: false);
const _options = [
  _current,
  NevoAlpinaOption(value: 1, label: 'English'),
  NevoAlpinaOption(value: 2, label: 'Português'),
];

Widget _host(Widget child) => MaterialApp(
  home: Material(
    child: Center(child: SizedBox(width: 188, child: child)),
  ),
);

Iterable<BoxDecoration> _decorations(WidgetTester tester, Finder control) =>
    tester
        .widgetList<DecoratedBox>(
          find.descendant(of: control, matching: find.byType(DecoratedBox)),
        )
        .map((box) => box.decoration)
        .whereType<BoxDecoration>();

void _expectBorder(WidgetTester tester, Finder control, Color color) {
  expect(
    _decorations(tester, control).map((decoration) => decoration.border),
    contains(Border.all(color: color, width: 2)),
  );
}

void main() {
  const colors = NevoAlpinaColors.light();

  testWidgets('TextField works in a WidgetsApp without a Material host', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    const locale = Locale('pt', 'BR');
    await tester.pumpWidget(
      WidgetsApp(
        color: Colors.white,
        locale: locale,
        supportedLocales: const [locale],
        builder: (context, _) => Overlay(
          initialEntries: [
            OverlayEntry(
              builder: (context) => Center(
                child: SizedBox(
                  width: 250,
                  child: NevoAlpinaTextField(
                    label: 'Arquivo',
                    controller: controller,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    final field = find.byType(TextField);
    final context = tester.element(field);
    expect(Material.maybeOf(context), isNotNull);
    expect(Localizations.localeOf(context), locale);
    expect(MaterialLocalizations.of(context).copyButtonLabel, 'Copiar');
    await tester.enterText(field, 'credenciais.json');
    expect(controller.text, 'credenciais.json');
    expect(tester.takeException(), isNull);
  });

  for (final field in [true, false]) {
    final family = field ? 'TextField' : 'Select';
    testWidgets(
      'T010 SCENARIO: $family default, hover, pressed, focus and disabled',
      (tester) async {
        // GIVEN an enabled control with a caller-owned focus node.
        final focus = FocusNode();
        addTearDown(focus.dispose);
        final controller = TextEditingController(text: 'Offline');
        addTearDown(controller.dispose);
        final calls = <Object>[];
        Widget control(bool enabled) => field
            ? NevoAlpinaTextField(
                label: 'Language',
                controller: controller,
                enabled: enabled,
                focusNode: focus,
                onChanged: calls.add,
              )
            : NevoAlpinaSelect<int>(
                label: 'Language',
                options: _options,
                initialValue: _current,
                focusNode: focus,
                onChanged: enabled ? calls.add : null,
              );
        final finder = find.byType(
          field ? NevoAlpinaTextField : NevoAlpinaSelect<int>,
        );
        void expectSurface(NevoAlpinaColorRole role) {
          expect(
            _decorations(tester, finder).map((box) => box.color),
            contains(colors[role]),
          );
        }

        await tester.pumpWidget(_host(control(true)));
        expectSurface(NevoAlpinaColorRole.surfaceField);

        // WHEN hovering and pressing the surface without activating it.
        final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await mouse.addPointer();
        addTearDown(mouse.removePointer);
        final position = tester.getCenter(find.text('Offline'));
        await mouse.moveTo(position);
        await tester.pump();
        expectSurface(NevoAlpinaColorRole.surfaceHover);
        await mouse.down(position);
        await tester.pump();
        expectSurface(NevoAlpinaColorRole.surfacePressed);
        await mouse.cancel();
        await mouse.moveTo(Offset.zero);
        await tester.pump();
        expectSurface(NevoAlpinaColorRole.surfaceField);

        // THEN keyboard focus has its own outline, independent of pointer state.
        focus.requestFocus();
        await tester.pumpAndSettle();
        _expectBorder(tester, finder, colors[NevoAlpinaColorRole.focusRing]);

        // WHEN disabled, THEN the control keeps its value and refuses activation.
        await tester.pumpWidget(_host(control(false)));
        await tester.pumpAndSettle();
        await tester.tapAt(position);
        await tester.pumpAndSettle();
        expectSurface(NevoAlpinaColorRole.surfaceDisabled);
        expect(find.text('Offline'), findsOneWidget);
        expect(find.byType(MenuItemButton), findsNothing);
        expect(focus.hasFocus, isFalse);
        expect(calls, isEmpty);
      },
    );
  }

  testWidgets('T010 SCENARIO: empty input, editing, error and focus coexist', (
    tester,
  ) async {
    // GIVEN an empty labeled field with help, placeholder and unit.
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    final changes = <String>[];
    Widget field({String? error}) => _host(
      NevoAlpinaTextField(
        label: 'Duration',
        controller: controller,
        hint: 'Enter a number',
        unit: 'min',
        help: 'Use whole minutes',
        error: error,
        onChanged: changes.add,
      ),
    );
    await tester.pumpWidget(field());
    expect(find.text('Enter a number'), findsOneWidget);
    expect(find.text('Use whole minutes'), findsOneWidget);
    expect(find.text('min'), findsOneWidget);

    // WHEN editing and receiving an error from the host.
    await tester.enterText(find.byType(TextField), '0');
    await tester.pumpWidget(field(error: 'Enter a positive value'));
    await tester.pumpAndSettle();

    // THEN the draft, focus, error and accessible context are preserved.
    expect(changes, ['0']);
    expect(controller.text, '0');
    expect(find.text('Enter a positive value'), findsOneWidget);
    final control = find.byType(NevoAlpinaTextField);
    _expectBorder(tester, control, colors[NevoAlpinaColorRole.feedbackError]);
    _expectBorder(tester, control, colors[NevoAlpinaColorRole.focusRing]);
    final node = tester.getSemantics(find.byType(TextField));
    expect(node.label, contains('Duration'));
    expect(node.label, contains('min'));
    expect(node.hint, contains('Enter a positive value'));
    expect(node.validationResult, SemanticsValidationResult.invalid);
    expect(node.value, '0');
  });

  testWidgets('T010 SCENARIO: read-only modes show the full controlled text', (
    tester,
  ) async {
    // GIVEN a long value and a selected unavailable option.
    const long = 'A long confirmed value that wraps onto multiple lines';
    final controller = TextEditingController(text: long);
    addTearDown(controller.dispose);
    final changes = <Object>[];

    // WHEN viewing both controls in read-only mode.
    await tester.pumpWidget(
      _host(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            NevoAlpinaTextField(
              label: 'Name',
              controller: controller,
              readOnly: true,
              onChanged: changes.add,
            ),
            NevoAlpinaSelect<int>(
              label: 'Language',
              options: _options,
              initialValue: _current,
              readOnly: true,
              onChanged: changes.add,
            ),
          ],
        ),
      ),
    );
    await tester.tap(find.text('Offline'));
    await tester.pump();

    // THEN both values remain readable, without editing or opening a menu.
    expect(tester.getSize(find.text(long)).height, greaterThan(20));
    expect(find.byType(EditableText), findsNothing);
    expect(find.byType(MenuItemButton), findsNothing);
    expect(find.byType(SelectionArea), findsNWidgets(2));
    final messenger = tester.binding.defaultBinaryMessenger;
    String? copied;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') copied = call.arguments['text'];
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    for (final value in [long, 'Offline']) {
      Focus.of(tester.element(find.text(value))).requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pumpAndSettle();
      expect(copied, value);
    }
    expect(changes, isEmpty);
    controller.text = 'Updated externally';
    await tester.pump();
    expect(find.text('Updated externally'), findsOneWidget);
  });

  testWidgets(
    'T010 SCENARIO: keyboard navigation is provisional until confirmed',
    (tester) async {
      // GIVEN a disabled selection and two available alternatives.
      final focus = FocusNode();
      addTearDown(focus.dispose);
      final changes = <int>[];
      await tester.pumpWidget(
        _host(
          NevoAlpinaSelect<int>(
            label: 'Language',
            options: _options,
            initialValue: _current,
            focusNode: focus,
            onChanged: changes.add,
          ),
        ),
      );
      focus.requestFocus();
      await tester.pumpAndSettle();
      expect(
        tester.getSemantics(find.bySemanticsLabel('Language')).value,
        'Offline',
      );

      // WHEN using the keyboard to highlight a different item and cancel.
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.byType(MenuItemButton), findsNWidgets(3));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(
        tester.getSemantics(find.bySemanticsLabel('Language')).value,
        'Offline',
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();

      // THEN Escape changes nothing and restores focus to the trigger.
      expect(find.byType(MenuItemButton), findsNothing);
      expect(find.text('Offline'), findsOneWidget);
      expect(focus.hasFocus, isTrue);
      expect(changes, isEmpty);

      // WHEN confirming the second enabled option, THEN the selection updates and reports the change.
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(changes, [2]);
      expect(find.text('Português'), findsOneWidget);
      expect(find.byType(MenuItemButton), findsNothing);
    },
  );

  testWidgets(
    'T010 SCENARIO: pointer selection emits enabled option values only',
    (tester) async {
      // GIVEN an unselected menu with both disabled and enabled options.
      final changes = <int>[];
      Widget menu({NevoAlpinaOption<int>? selected}) => _host(
        NevoAlpinaSelect<int>(
          label: 'Language',
          options: _options,
          initialValue: selected,
          hint: 'Choose',
          onChanged: changes.add,
        ),
      );
      await tester.pumpWidget(menu());

      // WHEN attempting a blocked choice and then confirming an enabled one.
      await tester.tap(find.text('Choose'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Offline'));
      await tester.pumpAndSettle();
      expect(changes, isEmpty);
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();

      // THEN the new value appears and the host receives one identity.
      expect(changes, [1]);
      expect(find.text('English'), findsOneWidget);
      await tester.pumpWidget(menu());
      expect(find.text('English'), findsOneWidget);
      final confirmed = NevoAlpinaOption(
        value: changes.single,
        label: 'English',
      );
      await tester.pumpWidget(menu(selected: confirmed));
      expect(find.text('English'), findsOneWidget);
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.check), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(changes, [1]);
      await tester.pumpWidget(menu(selected: _current));
      expect(find.text('Offline'), findsOneWidget);
      expect(changes, [1]);
    },
  );

  testWidgets(
    'T010 SCENARIO: unmounting the open selector preserves caller resources',
    (tester) async {
      // GIVEN an open menu and a caller-owned trigger focus node.
      final focus = FocusNode();
      addTearDown(focus.dispose);
      final changes = <int>[];
      await tester.pumpWidget(
        _host(
          NevoAlpinaSelect<int>(
            label: 'Language',
            options: _options,
            initialValue: _current,
            focusNode: focus,
            onChanged: changes.add,
          ),
        ),
      );
      await tester.tap(find.text('Offline'));
      await tester.pumpAndSettle();
      expect(find.byType(MenuItemButton), findsNWidgets(3));

      // WHEN the host removes the trigger without making a selection.
      await tester.pumpWidget(_host(const SizedBox.shrink()));
      await tester.pumpAndSettle();

      // THEN the menu is gone and another control can reuse the focus node.
      expect(find.byType(MenuItemButton), findsNothing);
      expect(changes, isEmpty);
      await tester.pumpWidget(
        _host(Focus(focusNode: focus, child: const Text('Replacement'))),
      );
      focus.requestFocus();
      await tester.pumpAndSettle();
      expect(focus.hasPrimaryFocus, isTrue);
    },
  );

  testWidgets(
    'T010 SCENARIO: empty or fully blocked options preserve selection',
    (tester) async {
      // GIVEN a controlled selection unrelated to option availability.
      final changes = <int>[];
      for (final options in <List<NevoAlpinaOption<int>>>[
        [],
        [_current],
      ]) {
        await tester.pumpWidget(
          _host(
            NevoAlpinaSelect<int>(
              label: 'Language',
              options: options,
              initialValue: _current,
              help: 'No alternatives',
              onChanged: changes.add,
            ),
          ),
        );

        // WHEN attempting to open the menu.
        await tester.tap(find.text('Offline'));
        await tester.pumpAndSettle();

        // THEN the value and guidance remain visible without a selection event.
        expect(find.text('No alternatives'), findsOneWidget);
        expect(find.text('Offline'), findsOneWidget);
        expect(find.byType(MenuItemButton), findsNothing);
        expect(changes, isEmpty);
      }
    },
  );
}
