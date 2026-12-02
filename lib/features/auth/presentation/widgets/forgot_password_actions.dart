import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/forgot_password_cubit.dart';

class ForgotPasswordActions extends StatelessWidget {
  const ForgotPasswordActions({required this.email, super.key});

  final String email;

  @override
  Widget build(BuildContext context) {
    final ForgotPasswordCubit cubit = context.read<ForgotPasswordCubit>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FilledButton(
          style: VxTheme.mintButton,
          onPressed: cubit.canSubmit(email) ? () => cubit.submit(email) : null,
          child: Text(t.auth.sendResetLink),
        ),
        VxLinkPrompt(
          prompt: t.auth.rememberPassword,
          action: t.auth.signIn,
          onPressed: () => const SignInPageRoute().go(context),
          onBlue: true,
        ),
      ],
    );
  }
}
