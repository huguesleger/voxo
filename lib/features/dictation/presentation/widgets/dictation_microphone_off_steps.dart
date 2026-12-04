import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class DictationMicrophoneOffSteps extends StatelessWidget {
  const DictationMicrophoneOffSteps({super.key});

  @override
  Widget build(BuildContext context) {
    final (String enableLead, String enableEmphasis) = switch (defaultTargetPlatform) {
      TargetPlatform.iOS || TargetPlatform.macOS => (t.dictation.stepEnableLead, t.dictation.stepEnableIos),
      TargetPlatform.android || TargetPlatform.fuchsia || TargetPlatform.linux || TargetPlatform.windows => (
        t.dictation.stepEnableAndroidLead,
        t.dictation.stepEnableAndroid,
      ),
    };
    return VxHeroPanel(
      children: <Widget>[
        VxNumberedStep(number: 1, lead: t.dictation.stepOpenLead, emphasis: t.dictation.stepOpenEmphasis),
        VxNumberedStep(number: 2, lead: t.dictation.stepAppLead, emphasis: t.dictation.stepAppEmphasis),
        VxNumberedStep(number: 3, lead: enableLead, emphasis: enableEmphasis),
      ],
    );
  }
}
