import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_mode.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_form.dart';

class AuthCard extends StatelessWidget {
  const AuthCard({required this.mode, required this.state, super.key});

  final AuthMode mode;
  final AuthState state;

  @override
  Widget build(BuildContext context) => VxFormCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Semantics(
          header: true,
          child: Text(
            switch (mode) {
              SignInMode() => t.auth.signInTitle,
              RegisterMode() => t.auth.registerTitle,
            },
            style: VxTextStyles.headline,
          ),
        ),
        const SizedBox(height: VxSpacing.large),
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
  );
}
