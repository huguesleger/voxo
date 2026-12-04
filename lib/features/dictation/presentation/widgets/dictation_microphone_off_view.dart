import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_microphone_off_steps.dart';

class DictationMicrophoneOffView extends StatelessWidget {
  const DictationMicrophoneOffView({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        VxBrandTopBar(onBack: Some(() => Navigator.of(context).pop())),
        const SizedBox(height: VxSpacing.large),
        VxHeroIntro(
          illustration: Assets.illustrations.microphoneOff,
          title: t.dictation.microphoneOffTitle,
          message: VxHeroMessage(text: t.dictation.microphoneOffMessage),
        ),
        const SizedBox(height: VxSpacing.extraLarge),
        const DictationMicrophoneOffSteps(),
      ],
    ),
  );
}
