// The library targets the SDK-only Material host.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

const _action = NevoAlpinaColorRole.actionPrimary;
const _spacing = NevoAlpinaMetric.spacingControl;
const _rootInk = Color(0xFF164967);
const _regionInk = Color(0xFF165934);
const _instanceInk = Color(0xFF57207A);
const _updatedInk = Color(0xFF712033);

NevoAlpinaThemeOverrides _appearance(Color color, double size, double spacing) {
  return NevoAlpinaThemeOverrides(
    colors: {_action: color},
    metrics: {_spacing: spacing},
    textStyles: {
      NevoAlpinaTextRole.action: TextStyle(fontSize: size),
      NevoAlpinaTextRole.body: TextStyle(fontSize: size),
    },
  );
}

void _expectButton(
  WidgetTester tester,
  String label,
  Color color,
  double size,
  double spacing,
) {
  final button = find.widgetWithText(NevoAlpinaButton, label);
  final box = tester.widget<DecoratedBox>(
    find.descendant(of: button, matching: find.byType(DecoratedBox)).first,
  );
  expect((box.decoration as BoxDecoration).color, color, reason: label);
  expect(
    tester.widget<Text>(find.text(label)).style!.fontSize,
    size,
    reason: label,
  );
  final padding = tester.widget<Padding>(
    find.descendant(of: button, matching: find.byType(Padding)).first,
  );
  expect(padding.padding.horizontal, spacing * 2, reason: label);
}

void main() {
  testWidgets(
    'T016 SCENARIO: each visual attribute follows its nearest definition',
    (tester) async {
      // GIVEN a root, sibling regions, a nested scope and one customized action.
      final light = NevoAlpinaThemeData.light();
      final general = _appearance(_rootInk, 15, 10);
      final local = _appearance(_regionInk, 17, 16);
      final nested = NevoAlpinaThemeOverrides(metrics: const {_spacing: 19});
      final instance = NevoAlpinaThemeOverrides(
        colors: const {_action: _instanceInk},
      );
      var calls = 0;
      Widget button(String label, [NevoAlpinaThemeOverrides? overrides]) =>
          NevoAlpinaButton(
            label: label,
            overrides: overrides,
            onPressed: () => calls++,
          );
      final children = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          button('Local'),
          NevoAlpinaTheme.region(
            overrides: nested,
            child: Column(
              children: [button('Nested'), button('Instance', instance)],
            ),
          ),
        ],
      );
      final sibling = NevoAlpinaTheme.region(child: button('Sibling'));
      Widget host(
        NevoAlpinaThemeOverrides root,
        NevoAlpinaThemeOverrides? region,
      ) => MaterialApp(
        home: NevoAlpinaTheme(
          data: light.applyOverrides(root),
          accessibilityPreferences: const NevoAlpinaAccessibilityPreferences(
            reduceTransparency: true,
          ),
          child: Column(
            children: [
              NevoAlpinaTheme.region(overrides: region, child: children),
              sibling,
            ],
          ),
        ),
      );

      // WHEN every level supplies a subset of attributes.
      await tester.pumpWidget(host(general, local));
      // THEN only the matching role in the closest scope wins.
      _expectButton(tester, 'Local', _regionInk, 17, 16);
      _expectButton(tester, 'Nested', _regionInk, 17, 19);
      _expectButton(tester, 'Instance', _instanceInk, 17, 19);
      _expectButton(tester, 'Sibling', _rootInk, 15, 10);
      expect(
        NevoAlpinaTheme.accessibilityOf(tester.element(find.text('Nested')))
            .reduceTransparency,
        isTrue,
      );

      // WHEN the general theme changes and the region only overrides typography.
      final updated = _appearance(_updatedInk, 16, 12);
      final partial = NevoAlpinaThemeOverrides(
        textStyles: const {
          NevoAlpinaTextRole.action: TextStyle(letterSpacing: 1.5),
        },
      );
      await tester.pumpWidget(host(updated, partial));
      // THEN missing attributes fall through independently, including text style fields.
      _expectButton(tester, 'Local', _updatedInk, 16, 12);
      _expectButton(tester, 'Instance', _instanceInk, 16, 19);
      _expectButton(tester, 'Sibling', _updatedInk, 16, 12);
      expect(
        tester.widget<Text>(find.text('Instance')).style!.letterSpacing,
        1.5,
      );
      expect(tester.widget<Text>(find.text('Sibling')).style!.letterSpacing, 0);

      // WHEN the caller removes the region's remaining adjustment.
      await tester.pumpWidget(host(updated, null));
      // THEN the inherited attributes return without activation.
      expect(
        tester.widget<Text>(find.text('Instance')).style!.letterSpacing,
        0,
      );
      _expectButton(tester, 'Nested', _updatedInk, 16, 19);
      expect(calls, 0);
    },
  );

  testWidgets(
    'T016 SCENARIO: a live editor and a pending button survive theme updates',
    (tester) async {
      // GIVEN two regions with independent fields and a pending action.
      final editor = TextEditingController();
      final other = TextEditingController(text: 'Other');
      final focus = FocusNode();
      addTearDown(editor.dispose);
      addTearDown(other.dispose);
      addTearDown(focus.dispose);
      var activations = 0;
      final edits = <String>[];
      final base = NevoAlpinaThemeData.light().applyOverrides(
        _appearance(_rootInk, 15, 10),
      );
      Widget host(NevoAlpinaThemeOverrides? overrides) => MaterialApp(
        home: Material(
          child: NevoAlpinaTheme(
            data: base,
            child: Column(
              children: [
                NevoAlpinaTheme.region(
                  overrides: overrides,
                  child: Column(
                    children: [
                      NevoAlpinaTextField(
                        label: 'Draft',
                        controller: editor,
                        focusNode: focus,
                        onChanged: edits.add,
                      ),
                      NevoAlpinaButton(
                        label: 'Send',
                        loadingLabel: 'Sending',
                        onPressed: () => activations++,
                      ),
                    ],
                  ),
                ),
                NevoAlpinaTheme.region(
                  child: Column(
                    children: [
                      NevoAlpinaTextField(label: 'Other', controller: other),
                      NevoAlpinaButton(
                        label: 'Next',
                        onPressed: () => activations++,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpWidget(host(null));
      final field = find.byType(TextField).first;
      await tester.enterText(field, 'Ação em curso');
      editor.selection = const TextSelection(baseOffset: 1, extentOffset: 4);
      await tester.pump();
      final draft = editor.value;
      final editable = tester.state<EditableTextState>(
        find.byType(EditableText).first,
      );
      expect(focus.hasPrimaryFocus, isTrue);

      // WHEN applying and then clearing local appearance while editing.
      for (final adjusted in [true, false]) {
        await tester.pumpWidget(
          host(adjusted ? _appearance(_regionInk, 18, 20) : null),
        );
        await tester.pump();
        // THEN fields retain identity, focus and selection, and actions stay controlled.
        expect(
          tester.state<EditableTextState>(find.byType(EditableText).first),
          same(editable),
        );
        expect(focus.hasPrimaryFocus, isTrue);
        expect(editor.value, draft);
        expect(other.text, 'Other');
        expect(edits, ['Ação em curso']);
        final current = tester.widget<TextField>(field);
        expect(current.style!.fontSize, adjusted ? 18 : 15);
        expect(
          current.decoration!.contentPadding!.horizontal,
          adjusted ? 40 : 20,
        );
        expect(
          tester.widget<TextField>(find.byType(TextField).last).style!.fontSize,
          15,
        );
        _expectButton(
          tester,
          'Send',
          adjusted ? _regionInk : _rootInk,
          adjusted ? 18 : 15,
          adjusted ? 20 : 10,
        );
        _expectButton(tester, 'Next', _rootInk, 15, 10);
        expect(find.bySemanticsLabel('Sending'), findsOneWidget);
        expect(find.byIcon(Icons.hourglass_top), findsOneWidget);
        expect(activations, 0);
      }
    },
  );
}
