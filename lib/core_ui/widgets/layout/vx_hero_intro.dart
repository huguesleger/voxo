import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxHeroIntro extends StatelessWidget {
  const VxHeroIntro({
    required this.illustration,
    required this.title,
    required this.message,
    this.illustrationHeight = 180,
    super.key,
  });

  final SvgGenImage illustration;
  final String title;
  final Widget message;
  final double illustrationHeight;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Center(
        child: ExcludeSemantics(child: illustration.svg(height: illustrationHeight)),
      ),
      const SizedBox(height: VxSpacing.large),
      Semantics(
        header: true,
        child: Text(title, textAlign: TextAlign.center, style: VxTextStyles.display),
      ),
      const SizedBox(height: VxSpacing.small),
      Semantics(liveRegion: true, child: message),
    ],
  );
}
