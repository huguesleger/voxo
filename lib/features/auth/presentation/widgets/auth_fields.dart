import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_mode.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_forgot_password_link.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_password_rules.dart';

class AuthFields extends StatelessWidget {
  const AuthFields({required this.draft, super.key});

  final AuthDraft draft;

  @override
  Widget build(BuildContext context) {
    final AuthCubit cubit = context.read<AuthCubit>();
    final bool mismatch = draft.confirmation.isNotEmpty && !draft.password.startsWith(draft.confirmation);
    const Widget gap = SizedBox(height: VxSpacing.fieldGap);
    return AutofillGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ...switch (cubit.mode) {
            SignInMode() => const <Widget>[],
            RegisterMode() => <Widget>[
              VxTextField(
                label: t.auth.name,
                hint: Some(t.auth.nameHint),
                icon: const Some(VxIcons.person),
                initialValue: draft.name,
                autofillHints: const <String>[AutofillHints.name],
                textCapitalization: TextCapitalization.words,
                onChanged: Some((String name) => cubit.update(name: Some(name))),
                onBlue: true,
              ),
              gap,
            ],
          },
          VxTextField(
            label: t.auth.email,
            hint: Some(t.auth.emailHint),
            icon: const Some(VxIcons.email),
            initialValue: draft.email,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const <String>[AutofillHints.email],
            autocorrect: false,
            onChanged: Some((String email) => cubit.update(email: Some(email))),
            onBlue: true,
          ),
          gap,
          VxPasswordField(
            label: t.auth.password,
            hint: t.auth.passwordHint,
            showLabel: t.auth.showPassword,
            hideLabel: t.auth.hidePassword,
            initialValue: draft.password,
            autofillHints: switch (cubit.mode) {
              SignInMode() => const <String>[AutofillHints.password],
              RegisterMode() => const <String>[AutofillHints.newPassword],
            },
            onChanged: (String password) => cubit.update(password: Some(password)),
            onBlue: true,
          ),
          ...switch (cubit.mode) {
            SignInMode() => const <Widget>[AuthForgotPasswordLink()],
            RegisterMode() => <Widget>[
              AuthPasswordRules(password: draft.password),
              gap,
              VxPasswordField(
                label: t.auth.confirmPassword,
                hint: t.auth.confirmPasswordHint,
                showLabel: t.auth.showPassword,
                hideLabel: t.auth.hidePassword,
                initialValue: draft.confirmation,
                autofillHints: const <String>[AutofillHints.newPassword],
                error: mismatch ? Some(t.auth.passwordMismatch) : const None(),
                onChanged: (String confirmation) => cubit.update(confirmation: Some(confirmation)),
                onBlue: true,
              ),
            ],
          },
        ],
      ),
    );
  }
}
