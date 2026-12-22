import 'package:flutter/gestures.dart';
// Exercise the same SDK-only widgets as the design system.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

const _colors = NevoAlpinaColors.light();

Widget _host(Widget control) => MaterialApp(
  home: Material(
    child: Center(
      child: SizedBox(width: 240, child: Center(child: control)),
    ),
  ),
);

Finder _box(Finder control, {Color? color, Color? ring, BoxShape? shape}) =>
    find.descendant(
      of: control,
      matching: find.byWidgetPredicate((element) {
        if (element is! DecoratedBox || element.decoration is! BoxDecoration) {
          return false;
        }
        final box = element.decoration as BoxDecoration;
        return (color == null || box.color == color) &&
            (shape == null || box.shape == shape) &&
            (ring == null ||
                (box.border?.top.color == ring && box.border?.top.width == 2));
      }),
    );

Future<TestGesture> _hover(WidgetTester tester, Finder target) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await mouse.addPointer();
  await mouse.moveTo(tester.getCenter(target));
  await tester.pump();
  return mouse;
}

void main() {
  for (final active in [false, true]) {
    testWidgets(
      'T011 SCENARIO: Switch $active handles five states and reports one intent',
      (tester) async {
        // GIVEN the owner supplies a value, a label and a description.
        final calls = <bool>[];
        Widget view(ValueChanged<bool>? onChanged, {bool? initial}) => _host(
          NevoAlpinaSwitch(
            label: 'Alerts',
            description: 'For this session',
            initialValue: initial ?? active,
            onChanged: onChanged,
          ),
        );
        await tester.pumpWidget(view(calls.add));
        final target = find.byType(NevoAlpinaSwitch);
        final track = _box(
          target,
          color:
              _colors[active
                  ? NevoAlpinaColorRole.actionPrimary
                  : NevoAlpinaColorRole.borderControl],
        );
        expect(tester.getSize(track), const Size(36, 20));
        final thumb = _box(target, shape: BoxShape.circle);
        expect(tester.getSize(thumb), const Size.square(16));
        expect(
          tester.getCenter(thumb).dx - tester.getCenter(track).dx,
          active ? 8 : -8,
        );
        expect(
          tester.getSemantics(target),
          isSemantics(
            isToggled: active,
            hasToggledState: true,
            hasTapAction: true,
          ),
        );
        expect(
          find.bySemanticsLabel(
            RegExp('Alerts.*For this session', dotAll: true),
          ),
          findsOneWidget,
        );

        // WHEN tabbing, activating with Space, hovering and pressing.
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pumpAndSettle();
        expect(
          _box(
            target,
            ring:
                _colors[active
                    ? NevoAlpinaColorRole.surfaceBackdrop
                    : NevoAlpinaColorRole.focusRing],
          ),
          findsOneWidget,
        );
        await tester.sendKeyEvent(LogicalKeyboardKey.space);
        await tester.pump();
        expect(calls, [!active]);
        expect(tester.getSemantics(target), isSemantics(isToggled: !active));
        await tester.pumpWidget(view(calls.add));
        expect(tester.getSemantics(target), isSemantics(isToggled: !active));
        final mouse = await _hover(tester, target);
        expect(
          _box(
            target,
            color:
                _colors[!active
                    ? NevoAlpinaColorRole.actionHover
                    : NevoAlpinaColorRole.textSecondary],
          ),
          findsOneWidget,
        );
        await mouse.down(tester.getCenter(target));
        await tester.pump(const Duration(milliseconds: 150));
        expect(
          _box(
            target,
            color:
                _colors[!active
                    ? NevoAlpinaColorRole.actionPressed
                    : NevoAlpinaColorRole.textPrimary],
          ),
          findsOneWidget,
        );
        await mouse.up();
        await mouse.removePointer();
        await tester.pumpAndSettle();

        // THEN the switch commits both changes without an owner echo.
        expect(calls, [!active, active]);
        expect(tester.getSemantics(target), isSemantics(isToggled: active));
        await tester.pumpWidget(view(null));
        await tester.tap(target);
        await tester.sendKeyEvent(LogicalKeyboardKey.space);
        await tester.pump();
        expect(calls, [!active, active]);
        expect(
          _box(target, color: _colors[NevoAlpinaColorRole.surfaceDisabled]),
          findsOneWidget,
        );
        expect(
          tester.getSemantics(target),
          isSemantics(isEnabled: false, hasTapAction: false, isToggled: active),
        );
        await tester.pumpWidget(view(null, initial: !active));
        expect(tester.getSemantics(target), isSemantics(isToggled: !active));
        expect(calls, [!active, active]);
      },
    );

    testWidgets(
      'T011 SCENARIO: Swatch selected=$active keeps selection independent from interaction',
      (tester) async {
        // GIVEN a named swatch at rest.
        const yellow = Color(0xFFFFE234);
        var calls = 0;
        await tester.pumpWidget(
          _host(
            NevoAlpinaSwatch(
              label: 'Yellow',
              color: yellow,
              selected: active,
              onPressed: () => calls++,
            ),
          ),
        );
        final target = find.byType(NevoAlpinaSwatch);
        expect(tester.getSize(target), const Size.square(32));
        expect(
          tester.getSize(_box(target, color: yellow)),
          const Size.square(22),
        );
        expect(
          find.byIcon(Icons.check_rounded),
          active ? findsOneWidget : findsNothing,
        );
        expect(
          tester.getSemantics(find.bySemanticsLabel('Yellow')),
          isSemantics(label: 'Yellow', isSelected: active, hasTapAction: true),
        );
        final selectedRing = _box(
          target,
          ring: _colors[NevoAlpinaColorRole.actionPrimary],
        );
        expect(selectedRing, active ? findsOneWidget : findsNothing);

        // WHEN focusing with Tab, activating via keyboard and clicking.
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pumpAndSettle();
        expect(
          _box(target, ring: _colors[NevoAlpinaColorRole.textPrimary]),
          findsOneWidget,
        );
        expect(selectedRing, active ? findsOneWidget : findsNothing);
        await tester.sendKeyEvent(LogicalKeyboardKey.space);
        await tester.pump();
        expect(calls, 1);
        expect(selectedRing, !active ? findsOneWidget : findsNothing);
        expect(
          tester.getSemantics(find.bySemanticsLabel('Yellow')),
          isSemantics(isSelected: !active),
        );
        final mouse = await _hover(tester, target);
        expect(
          _box(target, color: _colors[NevoAlpinaColorRole.surfaceHover]),
          findsOneWidget,
        );
        await mouse.down(tester.getCenter(target));
        await tester.pump(const Duration(milliseconds: 150));
        expect(
          _box(target, color: _colors[NevoAlpinaColorRole.surfacePressed]),
          findsOneWidget,
        );
        await mouse.up();
        await mouse.removePointer();
        await tester.pumpAndSettle();

        // THEN two activations restore the initial selection and preserve the name.
        expect(calls, 2);
        expect(
          tester.getSemantics(find.bySemanticsLabel('Yellow')),
          isSemantics(label: 'Yellow', isSelected: active),
        );
      },
    );
  }

  testWidgets('T011 SCENARIO: A standalone swatch reports its new selection', (
    tester,
  ) async {
    // GIVEN a swatch whose consumer observes changes without feeding them back.
    final changes = <bool>[];
    final theme = NevoAlpinaThemeOverrides(
      colors: const {NevoAlpinaColorRole.actionPrimary: Color(0xFF195C46)},
    );
    Widget view({bool selected = false, bool changedTheme = false}) => _host(
      NevoAlpinaTheme.region(
        overrides: changedTheme ? theme : null,
        child: NevoAlpinaSwatch(
          label: 'Ink',
          color: Colors.black,
          selected: selected,
          onChanged: changes.add,
        ),
      ),
    );
    final swatch = find.byType(NevoAlpinaSwatch);
    await tester.pumpWidget(view());

    // WHEN activating it and reapplying appearance without changing selection.
    await tester.tap(swatch);
    await tester.pump();
    await tester.pumpWidget(view(changedTheme: true));

    // THEN the mark persists and each subsequent activation reports the new state.
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    await tester.tap(swatch);
    await tester.pump();
    expect(find.byIcon(Icons.check_rounded), findsNothing);
    expect(changes, [true, false]);

    // A new supplied selection synchronizes silently.
    await tester.pumpWidget(view(selected: true));
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    expect(changes, [true, false]);
  });

  testWidgets(
    'T011 SCENARIO: A changed range clamps the current slider value',
    (tester) async {
      // GIVEN a local slider value near the top of the original range.
      final changes = <double>[];
      Widget view(double max) => _host(
        NevoAlpinaSlider(
          label: 'Gain',
          min: 0,
          max: max,
          initialValue: 0,
          onChanged: changes.add,
          divisions: 10,
        ),
      );
      await tester.pumpWidget(view(10));
      final slider = find.byType(Slider);
      await tester.drag(slider, const Offset(300, 0));
      await tester.pump();
      expect(tester.widget<Slider>(slider).value, 10);
      final before = changes.length;

      // WHEN the host tightens the range without changing the starting value.
      await tester.pumpWidget(view(5));

      // THEN the displayed value is valid and no user notification is emitted.
      expect(tester.widget<Slider>(slider).value, 5);
      expect(changes, hasLength(before));
    },
  );

  testWidgets('T011 SCENARIO: Swatch mark contrasts with the displayed fill', (
    tester,
  ) async {
    // GIVEN a selection with a custom ring over a dark surface.
    const custom = Color(0xFF26754B);
    Widget view(Color fill) => _host(
      NevoAlpinaSwatch(
        label: 'Sample',
        color: fill,
        selected: true,
        onPressed: () {},
        overrides: NevoAlpinaThemeOverrides(
          colors: const {
            NevoAlpinaColorRole.actionPrimary: custom,
            NevoAlpinaColorRole.surfaceGroup: Colors.black,
          },
        ),
      ),
    );
    final target = find.byType(NevoAlpinaSwatch);
    Color? mark() =>
        tester.widget<Icon>(find.byIcon(Icons.check_rounded)).color;
    await tester.pumpWidget(view(Colors.white));
    expect(mark(), Colors.black);
    expect(_box(target, ring: custom), findsOneWidget);

    // WHEN the owner changes to translucent white.
    await tester.pumpWidget(view(const Color(0x33FFFFFF)));

    // THEN contrast uses the composite color and selection remains distinct.
    expect(_box(target, color: const Color(0xFF333333)), findsOneWidget);
    expect(mark(), Colors.white);
    expect(_box(target, ring: custom), findsOneWidget);
  });

  testWidgets('T011 SCENARIO: Absent color differs from an alpha-zero color', (
    tester,
  ) async {
    // GIVEN a disabled option with no fill.
    Widget view(Color? color) => _host(
      NevoAlpinaSwatch(
        label: 'Sample',
        color: color,
        selected: true,
        onPressed: null,
      ),
    );
    await tester.pumpWidget(view(null));
    expect(find.byIcon(Icons.block), findsOneWidget);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Sample')),
      isSemantics(isEnabled: false, isSelected: true, hasTapAction: false),
    );

    // WHEN accepting a transparent color instead.
    await tester.pumpWidget(view(const Color(0x00000000)));
    // THEN the marker remains but the absence symbol disappears.
    expect(find.byIcon(Icons.block), findsNothing);
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
  });

  testWidgets(
    'T011 SCENARIO: Slider supports five states, range gestures and arrows',
    (tester) async {
      // GIVEN a slider with discrete steps.
      final calls = <double>[];
      Widget view({bool enabled = true, double value = 50}) => _host(
        NevoAlpinaSlider(
          label: 'Volume',
          min: 0,
          max: 100,
          value: value,
          unit: '%',
          divisions: 10,
          onChanged: enabled ? calls.add : null,
        ),
      );
      await tester.pumpWidget(view());
      final track = find.byType(Slider);
      SliderThemeData style() => SliderTheme.of(tester.element(track));
      expect(
        style().activeTrackColor,
        _colors[NevoAlpinaColorRole.actionPrimary],
      );
      expect(find.text('50%'), findsOneWidget);
      expect(
        tester.getSemantics(find.bySemanticsLabel('Volume')),
        isSemantics(
          label: 'Volume',
          value: '50%',
          isSlider: true,
          hasIncreaseAction: true,
          hasDecreaseAction: true,
        ),
      );

      // WHEN focusing and adjusting using arrows, a click, then a drag.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expect(
        _box(
          find.byType(NevoAlpinaSlider),
          ring: _colors[NevoAlpinaColorRole.focusRing],
        ),
        findsOneWidget,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(calls, [closeTo(60, 0.001)]);
      expect(find.text('60%'), findsOneWidget);
      await tester.pumpWidget(view());
      expect(find.text('60%'), findsOneWidget);
      final mouse = await _hover(tester, track);
      expect(
        style().activeTrackColor,
        _colors[NevoAlpinaColorRole.actionHover],
      );
      await mouse.down(tester.getCenter(track) + const Offset(60, 0));
      await tester.pump(const Duration(milliseconds: 150));
      expect(
        style().activeTrackColor,
        _colors[NevoAlpinaColorRole.actionPressed],
      );
      await mouse.up();
      await mouse.removePointer();
      await tester.pumpAndSettle();
      expect(calls.last, greaterThan(60));
      await tester.drag(track, const Offset(-300, 0));
      await tester.pumpAndSettle();

      // THEN the range is bounded and disabling keeps the latest value visible.
      expect(calls.last, 0);
      expect(calls, everyElement(inInclusiveRange(0, 100)));
      final count = calls.length;
      await tester.pumpWidget(view(enabled: false));
      await tester.tapAt(tester.getCenter(track) + const Offset(60, 0));
      await tester.pumpAndSettle();
      expect(calls, hasLength(count));
      expect(find.text('0%'), findsOneWidget);
      expect(
        tester.getSemantics(find.bySemanticsLabel('Volume')),
        isSemantics(isEnabled: false, hasIncreaseAction: false),
      );
      expect(
        style().disabledActiveTrackColor,
        _colors[NevoAlpinaColorRole.borderControl],
      );
      await tester.pumpWidget(view(enabled: false, value: 30));
      expect(find.text('30%'), findsOneWidget);
      expect(calls, hasLength(count));
    },
  );

  testWidgets('T011 SCENARIO: Equal bounds show a fixed formatted value', (
    tester,
  ) async {
    // GIVEN a fixed range and a custom formatter.
    final calls = <double>[];
    await tester.pumpWidget(
      _host(
        NevoAlpinaSlider(
          label: 'Interval',
          min: 2,
          max: 2,
          value: 2,
          format: (value) => '${value.toStringAsFixed(1)} s',
          onChanged: calls.add,
        ),
      ),
    );
    // WHEN attempting an adjustment.
    final slider = find.byType(Slider);
    await tester.drag(slider, const Offset(50, 0));
    await tester.pumpAndSettle();
    // THEN the value remains readable without any emitted intent.
    expect(calls, isEmpty);
    expect(find.text('2.0 s'), findsOneWidget);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Interval')),
      isSemantics(value: '2.0 s', isEnabled: false, hasIncreaseAction: false),
    );
  });

  testWidgets(
    'T011 SCENARIO: preserve fractional values without a custom formatter',
    (tester) async {
      // GIVEN a continuous range with a fractional value and a unit.
      final slider = NevoAlpinaSlider(
        label: 'Speed',
        min: 0,
        max: 2,
        value: 1.25,
        unit: '×',
        onChanged: null,
      );
      // WHEN presenting its default value.
      await tester.pumpWidget(_host(slider));
      // THEN the visible and spoken values agree.
      expect(find.text('1.25×'), findsOneWidget);
      expect(
        tester.getSemantics(find.bySemanticsLabel('Speed')).value,
        '1.25×',
      );
    },
  );

  test('T011 SCENARIO: Reject invalid ranges and steps', () {
    // GIVEN invalid inputs WHEN constructing the slider THEN reject them.
    NevoAlpinaSlider create({
      double min = 0,
      double max = 1,
      double value = 0,
      int? divisions,
    }) => NevoAlpinaSlider(
      label: 'Test',
      min: min,
      max: max,
      value: value,
      divisions: divisions,
      onChanged: null,
    );
    expect(() => create(min: 2), throwsArgumentError);
    expect(() => create(min: double.negativeInfinity), throwsArgumentError);
    expect(() => create(max: double.infinity), throwsArgumentError);
    expect(() => create(value: double.nan), throwsArgumentError);
    expect(() => create(value: 2), throwsArgumentError);
    expect(() => create(divisions: 0), throwsArgumentError);
  });
}
