import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class DictationPermissionView extends StatelessWidget {
  const DictationPermissionView({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const VxBrandTopBar(),
        const SizedBox(height: VxSpacing.large),
        VxHeroIntro(
          illustration: Assets.illustrations.microphoneAccess,
          title: t.dictation.permissionTitle,
          message: VxHeroMessage(text: t.dictation.permissionMessage),
        ),
        const SizedBox(height: VxSpacing.extraLarge),
        VxHeroPanel(
          children: <Widget>[
            VxFeatureRow(
              icon: VxIcons.microphone,
              title: t.dictation.permissionOnlyTitle,
              text: t.dictation.permissionOnlyText,
            ),
            VxFeatureRow(
              icon: VxIcons.text,
              title: t.dictation.permissionControlTitle,
              text: t.dictation.permissionControlText,
            ),
          ],
        ),
      ],
    ),
  );
}
