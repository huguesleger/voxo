import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

const double _illustrationHeight = 210;

class ForgotPasswordIntro extends StatelessWidget {
  const ForgotPasswordIntro({required this.illustration, required this.title, required this.message, super.key});

  final SvgGenImage illustration;
  final String title;
  final Widget message;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Center(
        child: ExcludeSemantics(child: illustration.svg(height: _illustrationHeight)),
      ),
      const SizedBox(height: VxSpacing.large),
      Semantics(
        header: true,
        child: Text(title, textAlign: TextAlign.center, style: VxTextStyles.display),
      ),
      const SizedBox(height: VxSpacing.fieldGap),
      Semantics(liveRegion: true, child: message),
    ],
  );
}
