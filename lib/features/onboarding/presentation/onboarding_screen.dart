import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Some;
import 'package:go_router/go_router.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_exit.dart';
import 'package:voxo/features/onboarding/presentation/bloc/onboarding_step.dart';
import 'package:voxo/features/onboarding/presentation/widgets/onboarding_footer.dart';
import 'package:voxo/features/onboarding/presentation/widgets/onboarding_step_view.dart';
import 'package:voxo/features/onboarding/presentation/widgets/onboarding_top_bar.dart';

const Duration _turn = Duration(milliseconds: 300);

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pages = PageController();

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _next() => unawaited(_pages.nextPage(duration: _turn, curve: Curves.easeOut));

  Future<void> _leave(OnboardingExit exit) async {
    await context.read<OnboardingCubit>().finish();
    if (!mounted) {
      return;
    }
    context.go(switch (exit) {
      OnboardingExit.welcome => const WelcomePageRoute().location,
      OnboardingExit.register => const RegisterPageRoute().location,
      OnboardingExit.signIn => const SignInPageRoute().location,
    });
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<OnboardingCubit, OnboardingStep>(
    builder: (BuildContext context, OnboardingStep step) => VxHeroPage(
      footer: Some(OnboardingFooter(step: step, onNext: _next, onLeave: _leave)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          OnboardingTopBar(step: step, onSkip: () => _leave(OnboardingExit.welcome)),
          Expanded(
            child: PageView(
              controller: _pages,
              onPageChanged: context.read<OnboardingCubit>().show,
              children: <Widget>[
                for (final OnboardingStep page in OnboardingStep.values) OnboardingStepView(step: page),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
