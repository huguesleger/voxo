import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/forgot_password_cubit.dart';
import 'package:voxo/features/auth/presentation/widgets/forgot_password_actions.dart';
import 'package:voxo/features/auth/presentation/widgets/forgot_password_form.dart';
import 'package:voxo/features/auth/presentation/widgets/forgot_password_intro.dart';
import 'package:voxo/features/auth/presentation/widgets/forgot_password_message.dart';
import 'package:voxo/features/auth/presentation/widgets/forgot_password_sent_actions.dart';
import 'package:voxo/features/auth/presentation/widgets/forgot_password_sent_message.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
    builder: (BuildContext context, ForgotPasswordState state) => VxHeroPage(
      footer: switch (state) {
        ForgotPasswordEditing(:final String email) ||
        ForgotPasswordFailed(:final String email) => Some(ForgotPasswordActions(email: email)),
        ForgotPasswordSent(:final Duration resendIn) => Some(ForgotPasswordSentActions(resendIn: resendIn)),
        ForgotPasswordSending() => const None(),
      },
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Align(
              alignment: Alignment.centerLeft,
              child: VxRoundIconButton(
                icon: VxIcons.back,
                style: VxRoundIconStyle.onBlue,
                size: VxSpacing.tapTarget + 6,
                onPressed: () => const SignInPageRoute().go(context),
              ),
            ),
            const SizedBox(height: VxSpacing.medium),
            switch (state) {
              ForgotPasswordSent(:final String email) => ForgotPasswordIntro(
                illustration: Assets.illustrations.emailSent,
                title: t.auth.resetSentTitle,
                message: ForgotPasswordSentMessage(email: email),
              ),
              ForgotPasswordEditing() || ForgotPasswordSending() || ForgotPasswordFailed() => ForgotPasswordIntro(
                illustration: Assets.illustrations.forgotPassword,
                title: t.auth.forgotTitle,
                message: ForgotPasswordMessage(text: t.auth.forgotSubtitle),
              ),
            },
            const SizedBox(height: VxSpacing.extraLarge),
            switch (state) {
              ForgotPasswordEditing(:final String email) => ForgotPasswordForm(email: email, failure: const None()),
              ForgotPasswordFailed(:final String email, :final AppFailure failure) => ForgotPasswordForm(
                email: email,
                failure: Some(failure),
              ),
              ForgotPasswordSending() => const VxLoader(onBlue: true),
              ForgotPasswordSent() => VxInfoBanner(message: t.auth.resetSentHint, onBlue: true),
            },
          ],
        ),
      ),
    ),
  );
}
