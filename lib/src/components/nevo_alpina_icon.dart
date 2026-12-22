import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A glyph from the Névoa Alpina icon collection.
enum NevoAlpinaGlyph {
  world('world.svg'),
  subtitles('subtitle.svg'),
  waveform('waves.svg'),
  monitor('monitor.svg'),
  restore('restore.svg'),
  check('check.svg');

  const NevoAlpinaGlyph(this._fileName);

  final String _fileName;
}

/// Displays a vector from the design system in a square slot.
///
/// Pass [semanticLabel] for a standalone icon. Leave it null when adjacent
/// text or the containing control already provides the accessible name.
class NevoAlpinaIcon extends StatelessWidget {
  const NevoAlpinaIcon(
    this.glyph, {
    super.key,
    this.size = 18,
    this.color,
    this.semanticLabel,
  });

  final NevoAlpinaGlyph glyph;
  final double size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tint = color;
    final label = semanticLabel;
    final picture = SvgPicture.asset(
      'assets/icons/${glyph._fileName}',
      package: 'nevoalpina',
      width: size,
      height: size,
      colorFilter: tint == null
          ? null
          : ColorFilter.mode(tint, BlendMode.srcIn),
      excludeFromSemantics: true,
    );
    return label == null
        ? picture
        : Semantics(image: true, label: label, child: picture);
  }
}
