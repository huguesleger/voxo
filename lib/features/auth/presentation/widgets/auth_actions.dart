import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_mode.dart';

class AuthActions extends StatelessWidget {
  const AuthActions({required this.draft, super.key});

  final AuthDraft draft;

  @override
  Widget build(BuildContext context) {
    final AuthCubit cubit = context.read<AuthCubit>();
    final (String submit, String prompt, String action, VoidCallback open) = switch (cubit.mode) {
      SignInMode() => (
        t.auth.signIn,
        t.auth.noAccount,
        t.auth.register,
        () => const RegisterPageRoute().pushReplacement(context),
      ),
      RegisterMode() => (
        t.auth.registerSubmit,
        t.auth.haveAccount,
        t.auth.signIn,
        () => const SignInPageRoute().pushReplacement(context),
      ),
    };
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FilledButton(
          style: VxTheme.mintButton,
          onPressed: cubit.canSubmit(draft) ? () => cubit.submit(draft) : null,
          child: Text(submit),
        ),
        VxLinkPrompt(prompt: prompt, action: action, onPressed: open, onBlue: true),
      ],
    );
  }
}
