import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class WelcomeIntro extends StatelessWidget {
  const WelcomeIntro({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Semantics(header: true, child: Text(t.welcome.title, style: VxTextStyles.display)),
      const SizedBox(height: VxSpacing.fieldGap),
      Text(t.welcome.body, style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted)),
    ],
  );
}
