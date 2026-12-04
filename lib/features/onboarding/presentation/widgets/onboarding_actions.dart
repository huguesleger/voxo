import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_exit.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_step.dart';

class OnboardingActions extends StatelessWidget {
  const OnboardingActions({required this.step, required this.onNext, required this.onLeave, super.key});

  final OnboardingStep step;
  final VoidCallback onNext;
  final ValueChanged<OnboardingExit> onLeave;

  @override
  Widget build(BuildContext context) {
    final bool last = switch (step) {
      OnboardingStep.dictate || OnboardingStep.review => false,
      OnboardingStep.export => true,
    };
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (last)
          FilledButton(
            style: VxTheme.mintButton,
            onPressed: () => onLeave(OnboardingExit.register),
            child: Text(t.onboarding.createAccount),
          )
        else
          FilledButton.icon(
            style: VxTheme.mintButton,
            onPressed: onNext,
            iconAlignment: IconAlignment.end,
            icon: const Icon(VxIcons.forward),
            label: Text(t.onboarding.next),
          ),
        Visibility(
          visible: last,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: VxLinkPrompt(
            prompt: t.onboarding.haveAccount,
            action: t.onboarding.signIn,
            onPressed: () => onLeave(OnboardingExit.signIn),
            onBlue: true,
          ),
        ),
      ],
    );
  }
}
