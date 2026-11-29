import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_mode.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_actions.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_form.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthMode mode = context.read<AuthCubit>().mode;
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (BuildContext context, AuthState state) => VxPage(
        footer: switch (state) {
          AuthEditing(:final AuthDraft draft) || AuthFailed(:final AuthDraft draft) => Some(AuthActions(draft: draft)),
          AuthSubmitting() || Authenticated() => const None(),
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Align(
              alignment: Alignment.centerLeft,
              child: VxRoundIconButton(icon: VxIcons.back, onPressed: () => const WelcomePageRoute().go(context)),
            ),
            switch (mode) {
              SignInMode() => VxPageHeader(title: t.auth.signInTitle, subtitle: t.auth.signInSubtitle),
              RegisterMode() => VxPageHeader(title: t.auth.registerTitle, subtitle: t.auth.registerSubtitle),
            },
            switch (state) {
              AuthEditing(:final AuthDraft draft) => AuthForm(draft: draft, failure: const None()),
              AuthFailed(:final AuthDraft draft, :final AppFailure failure) => AuthForm(
                draft: draft,
                failure: Some(failure),
              ),
              AuthSubmitting() || Authenticated() => const Padding(
                padding: EdgeInsets.all(VxSpacing.extraLarge),
                child: VxLoader(),
              ),
            },
          ],
        ),
      ),
    );
  }
}
