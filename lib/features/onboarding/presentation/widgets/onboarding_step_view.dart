import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_step.dart';

class OnboardingStepView extends StatelessWidget {
  const OnboardingStepView({required this.step, super.key});

  final OnboardingStep step;

  @override
  Widget build(BuildContext context) {
    final (SvgGenImage illustration, String title, String body) = switch (step) {
      OnboardingStep.dictate => (
        Assets.illustrations.onboardingDictate,
        t.onboarding.dictateTitle,
        t.onboarding.dictateBody,
      ),
      OnboardingStep.review => (
        Assets.illustrations.onboardingReview,
        t.onboarding.reviewTitle,
        t.onboarding.reviewBody,
      ),
      OnboardingStep.export => (
        Assets.illustrations.onboardingExport,
        t.onboarding.exportTitle,
        t.onboarding.exportBody,
      ),
    };
    return Center(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Center(
              child: ExcludeSemantics(child: illustration.svg(height: 230)),
            ),
            const SizedBox(height: VxSpacing.extraLarge),
            Text(
              t.onboarding.stepOf(number: step.index + 1, total: OnboardingStep.values.length),
              textAlign: TextAlign.center,
              style: VxTextStyles.overline.copyWith(color: VxColors.mint, fontSize: 13),
            ),
            const SizedBox(height: VxSpacing.small),
            Semantics(
              header: true,
              child: Text(title, textAlign: TextAlign.center, style: VxTextStyles.display),
            ),
            const SizedBox(height: VxSpacing.fieldGap),
            VxHeroMessage(text: body),
          ],
        ),
      ),
    );
  }
}
