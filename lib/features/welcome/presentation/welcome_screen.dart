import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/welcome/presentation/widgets/welcome_actions.dart';
import 'package:voxo/features/welcome/presentation/widgets/welcome_brand.dart';
import 'package:voxo/features/welcome/presentation/widgets/welcome_intro.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => const VxHeroPage(
    footer: Some(WelcomeActions()),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SizedBox(height: VxSpacing.large),
        WelcomeBrand(),
        Expanded(
          child: Center(child: FittedBox(child: VxVoiceHalo())),
        ),
        WelcomeIntro(),
      ],
    ),
  );
}
