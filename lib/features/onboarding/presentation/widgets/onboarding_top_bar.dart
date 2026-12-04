import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_step.dart';

class OnboardingTopBar extends StatelessWidget {
  const OnboardingTopBar({required this.step, required this.onSkip, super.key});

  final OnboardingStep step;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: VxSpacing.tapTarget,
    child: Row(
      children: <Widget>[
        const VxLogo(height: 30, variant: VxLogoVariant.white),
        const Spacer(),
        switch (step) {
          OnboardingStep.dictate || OnboardingStep.review => TextButton(
            style: TextButton.styleFrom(
              minimumSize: const Size(0, VxSpacing.tapTarget),
              foregroundColor: VxColors.onBlueMuted,
            ).merge(VxTheme.onBlueTextButton),
            onPressed: onSkip,
            child: Text(t.onboarding.skip),
          ),
          OnboardingStep.export => const SizedBox.shrink(),
        },
      ],
    ),
  );
}
