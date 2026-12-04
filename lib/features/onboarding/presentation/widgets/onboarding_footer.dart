import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_exit.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_step.dart';
import 'package:voxo/features/onboarding/presentation/widgets/onboarding_actions.dart';

class OnboardingFooter extends StatelessWidget {
  const OnboardingFooter({required this.step, required this.onNext, required this.onLeave, super.key});

  final OnboardingStep step;
  final VoidCallback onNext;
  final ValueChanged<OnboardingExit> onLeave;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      VxPageDots(count: OnboardingStep.values.length, current: step.index),
      const SizedBox(height: VxSpacing.large),
      OnboardingActions(step: step, onNext: onNext, onLeave: onLeave),
    ],
  );
}
