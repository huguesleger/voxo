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
import 'package:voxo/features/auth/presentation/widgets/forgot_password_sent_content.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
    builder: (BuildContext context, ForgotPasswordState state) => VxPage(
      footer: switch (state) {
        ForgotPasswordEditing(:final String email) ||
        ForgotPasswordFailed(:final String email) => Some(ForgotPasswordActions(email: email)),
        ForgotPasswordSent() => Some(
          FilledButton(onPressed: () => const SignInPageRoute().go(context), child: Text(t.auth.backToSignIn)),
        ),
        ForgotPasswordSending() => const None(),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Align(
            alignment: Alignment.centerLeft,
            child: VxRoundIconButton(icon: VxIcons.back, onPressed: () => const SignInPageRoute().go(context)),
          ),
          switch (state) {
            ForgotPasswordSent() => VxPageHeader(title: t.auth.resetSentTitle, subtitle: t.auth.resetSentSubtitle),
            ForgotPasswordEditing() || ForgotPasswordSending() || ForgotPasswordFailed() => VxPageHeader(
              title: t.auth.forgotTitle,
              subtitle: t.auth.forgotSubtitle,
            ),
          },
          switch (state) {
            ForgotPasswordEditing(:final String email) => ForgotPasswordForm(email: email, failure: const None()),
            ForgotPasswordFailed(:final String email, :final AppFailure failure) => ForgotPasswordForm(
              email: email,
              failure: Some(failure),
            ),
            ForgotPasswordSending() => const Padding(
              padding: EdgeInsets.all(VxSpacing.extraLarge),
              child: VxLoader(),
            ),
            ForgotPasswordSent(:final String email) => ForgotPasswordSentContent(email: email),
          },
        ],
      ),
    ),
  );
}
