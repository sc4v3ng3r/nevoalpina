import 'dart:ui' show SemanticsRole;

// Exercise the SDK Material host used by the palette.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

const _blue = NevoAlpinaColorOption(
  value: 3,
  label: 'Blue',
  color: Colors.blue,
);
const _gray = NevoAlpinaColorOption(
  value: 1,
  label: 'Gray',
  color: Colors.grey,
  enabled: false,
);
const _gold = NevoAlpinaColorOption(
  value: 2,
  label: 'Gold',
  color: Colors.amber,
);
const _none = NevoAlpinaColorOption(value: 7, label: 'No color');
const _clear = NevoAlpinaColorOption(
  value: 9,
  label: 'Transparent',
  color: Colors.transparent,
);

Widget _host(Widget child) => MaterialApp(
  home: Material(
    child: Center(child: SizedBox(width: 96, child: child)),
  ),
);

Future<void> _press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'T007 SCENARIO: inline choices preserve selection and focus during reflow',
    (tester) async {
      // GIVEN a wide palette with an explicit no-color choice selected.
      Widget view(double width) => MaterialApp(
        home: Material(
          child: Center(
            child: SizedBox(
              width: width,
              child: NevoAlpinaColorPalette<int>(
                label: 'Outline',
                options: const [_none, _blue, _gold],
                selected: _none.value,
                inline: true,
                onChanged: (_) {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpWidget(view(520));
      expect(
        tester.getCenter(find.text('Outline')).dy,
        tester.getCenter(find.text('No color')).dy,
      );
      expect(
        tester.getTopRight(find.bySemanticsLabel('Gold')).dx,
        lessThan(tester.getTopLeft(find.text('No color')).dx),
      );
      expect(find.byIcon(Icons.block), findsNothing);
      expect(find.byIcon(Icons.check_rounded), findsNothing);
      await _press(tester, LogicalKeyboardKey.tab);

      // WHEN the palette becomes narrow and the user moves to the next choice.
      await tester.pumpWidget(view(128));
      expect(
        tester.getCenter(find.text('Outline')).dy,
        lessThan(tester.getCenter(find.text('No color')).dy),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('No color')),
        isSemantics(isFocused: true, isChecked: true),
      );
      await _press(tester, LogicalKeyboardKey.arrowRight);

      // THEN the same radio group keeps focus and displays its new choice.
      expect(
        tester.getSemantics(find.bySemanticsLabel('Blue')),
        isSemantics(isFocused: true, isChecked: true),
      );
      expect(find.text('Blue'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'T018 SCENARIO: Tab visits each palette once and arrows follow the supplied order',
    (tester) async {
      // GIVEN two wrapping palettes whose callbacks only observe changes.
      final changes = <int>[];
      final exit = FocusNode();
      addTearDown(exit.dispose);
      Widget view({int? accent}) => _host(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            NevoAlpinaColorPalette<int>(
              label: 'Accent',
              options: const [_blue, _gray, _gold],
              selected: accent,
              onChanged: changes.add,
            ),
            NevoAlpinaColorPalette<int>(
              label: 'Background',
              options: const [_clear, _none],
              selected: _clear.value,
              onChanged: changes.add,
            ),
            TextButton(
              focusNode: exit,
              onPressed: () {},
              child: const Text('Exit'),
            ),
          ],
        ),
      );
      await tester.pumpWidget(view());

      void expectChoice(
        String label, {
        required bool focused,
        required bool checked,
      }) {
        expect(
          tester.getSemantics(find.bySemanticsLabel(label)),
          isSemantics(
            isFocused: focused,
            isChecked: checked,
            isInMutuallyExclusiveGroup: true,
          ),
        );
      }

      expect(
        tester.getSemantics(find.bySemanticsLabel('Accent')),
        isSemantics(role: SemanticsRole.radioGroup),
      );
      expect(find.text('Transparent'), findsOneWidget);
      expect(find.byIcon(Icons.block), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
      expect(
        tester.getTopLeft(find.bySemanticsLabel('Gold')).dy,
        greaterThan(tester.getTopLeft(find.bySemanticsLabel('Blue')).dy),
      );

      // WHEN entering an unselected group and cycling past a disabled option.
      await _press(tester, LogicalKeyboardKey.tab);
      expectChoice('Blue', focused: true, checked: false);
      expect(changes, isEmpty);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      expectChoice('Gold', focused: true, checked: true);
      expect(find.text('Gold'), findsOneWidget);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      expectChoice('Blue', focused: true, checked: true);
      await _press(tester, LogicalKeyboardKey.tab);
      expectChoice('Transparent', focused: true, checked: true);
      await _press(tester, LogicalKeyboardKey.arrowLeft);

      // THEN the explicit absence has its own ID, name and mark.
      expectChoice('No color', focused: true, checked: true);
      expectChoice('Blue', focused: false, checked: true);
      expect(find.text('No color'), findsOneWidget);
      expect(find.text('Transparent'), findsNothing);
      expect(find.byIcon(Icons.check_rounded), findsNWidgets(2));
      await _press(tester, LogicalKeyboardKey.tab);
      expect(exit.hasFocus, isTrue);
      expect(changes, [2, 3, 7]);

      // A rebuild retains both choices, then a new input synchronizes only Accent.
      await tester.pumpWidget(view());
      expect(find.text('No color'), findsOneWidget);
      expect(find.text('Blue'), findsOneWidget);
      await tester.pumpWidget(view(accent: _gold.value));
      expect(find.text('Gold'), findsOneWidget);
      expect(find.text('No color'), findsOneWidget);
      expect(changes, [2, 3, 7]);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.macOS),
  );

  testWidgets(
    'T018 SCENARIO: A disabled selection remains readable without blocking traversal',
    (tester) async {
      // GIVEN an unavailable selection, including a label and a reason.
      final changes = <int>[];
      await tester.pumpWidget(
        _host(
          NevoAlpinaColorPalette<int>(
            label: 'Color',
            options: const [_gray, _blue, _gold],
            selected: _gray.value,
            help: 'Gray is unavailable',
            onChanged: changes.add,
          ),
        ),
      );
      expect(find.text('Gray is unavailable'), findsOneWidget);
      expect(
        tester.getSemantics(find.bySemanticsLabel('Gray')),
        isSemantics(isChecked: true, isEnabled: false, hasTapAction: false),
      );

      // WHEN attempting a disabled choice, then activating two available colors.
      await tester.tap(find.bySemanticsLabel('Gray'), warnIfMissed: false);
      await _press(tester, LogicalKeyboardKey.tab);
      expect(
        tester.getSemantics(find.bySemanticsLabel('Blue')),
        isSemantics(isFocused: true),
      );
      await _press(tester, LogicalKeyboardKey.space);
      await tester.tap(find.bySemanticsLabel('Gold'));
      await tester.pumpAndSettle();

      // THEN only enabled IDs are emitted and one committed choice is marked.
      expect(changes, [3, 2]);
      expect(find.text('Gold'), findsOneWidget);
      expect(find.text('Gray'), findsNothing);
      expect(find.text('Blue'), findsNothing);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    },
  );

  testWidgets(
    'T018 SCENARIO: Empty or unavailable palettes take no tab stops',
    (tester) async {
      // GIVEN a palette without choices and two without available actions.
      final next = FocusNode();
      addTearDown(next.dispose);
      await tester.pumpWidget(
        _host(
          Column(
            children: [
              NevoAlpinaColorPalette<int>(
                label: 'Empty',
                options: const [],
                onChanged: (_) => fail('Empty'),
              ),
              NevoAlpinaColorPalette<int>(
                label: 'Locked',
                options: const [_gray],
                onChanged: (_) => fail('Locked'),
              ),
              NevoAlpinaColorPalette<int>(
                label: 'Disabled',
                options: const [_blue],
                onChanged: null,
              ),
              TextButton(
                focusNode: next,
                onPressed: () {},
                child: const Text('Next'),
              ),
            ],
          ),
        ),
      );
      // WHEN traversing the controls.
      await _press(tester, LogicalKeyboardKey.tab);
      // THEN focus reaches the next available control.
      expect(next.hasFocus, isTrue);
      expect(
        tester.getSemantics(find.bySemanticsLabel('Blue')),
        isSemantics(isEnabled: false, hasTapAction: false),
      );
    },
  );

  testWidgets('T018 SCENARIO: Keep focus when names or order change', (
    tester,
  ) async {
    // GIVEN a selected blue swatch with an owner-supplied identifier.
    final changes = <int>[];
    Widget view(List<NevoAlpinaColorOption<int>> options) => _host(
      NevoAlpinaColorPalette<int>(
        label: 'Accent',
        options: options,
        selected: 3,
        onChanged: changes.add,
      ),
    );
    await tester.pumpWidget(view(const [_blue, _gold]));
    await _press(tester, LogicalKeyboardKey.tab);

    // WHEN the owner relabels the same choice and moves it.
    await tester.pumpWidget(
      view(const [
        _gold,
        NevoAlpinaColorOption(value: 3, label: 'Azul', color: Colors.blue),
      ]),
    );
    await tester.pumpAndSettle();

    // THEN the selection and focus stay on that ID without a callback.
    expect(
      tester.getSemantics(find.bySemanticsLabel('Azul')),
      isSemantics(isFocused: true, isChecked: true),
    );
    expect(changes, isEmpty);
  });

  test('T018 SCENARIO: Reject duplicate identifiers', () {
    // GIVEN duplicate IDs WHEN building the palette THEN reject ambiguous choices.
    expect(
      () => NevoAlpinaColorPalette<int>(
        label: 'Palette',
        options: const [
          _blue,
          NevoAlpinaColorOption(value: 3, label: 'Other'),
        ],
        onChanged: null,
      ),
      throwsArgumentError,
    );
  });
}
