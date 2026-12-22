import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nevoalpina/nevo_alpina.dart';

void main() {
  testWidgets(
    'T010 SCENARIO: GIVEN each design system glyph WHEN loaded THEN its package SVG can be decoded',
    (tester) async {
      for (final glyph in NevoAlpinaGlyph.values) {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(child: NevoAlpinaIcon(glyph)),
          ),
        );
        final svg = tester.widget<SvgPicture>(find.byType(SvgPicture));
        final info = await tester.runAsync(
          () => vg.loadPicture(svg.bytesLoader, null),
        );
        expect(info!.size.width, greaterThan(0));
        expect(info.size.height, greaterThan(0));
        info.picture.dispose();
      }
    },
  );

  testWidgets(
    'T010 SCENARIO: GIVEN a decorative icon and a standalone icon THEN only the standalone icon has a name',
    (tester) async {
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            children: [
              NevoAlpinaIcon(NevoAlpinaGlyph.world),
              NevoAlpinaIcon(NevoAlpinaGlyph.monitor, semanticLabel: 'Monitor'),
            ],
          ),
        ),
      );
      expect(find.bySemanticsLabel('Monitor'), findsOneWidget);
      expect(
        tester
            .widget<SvgPicture>(find.byType(SvgPicture).first)
            .excludeFromSemantics,
        isTrue,
      );
      semantics.dispose();
    },
  );
}
