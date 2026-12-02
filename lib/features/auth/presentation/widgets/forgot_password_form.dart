import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/forgot_password_cubit.dart';

class ForgotPasswordForm extends StatelessWidget {
  const ForgotPasswordForm({required this.email, required this.failure, super.key});

  final String email;
  final Option<AppFailure> failure;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      VxTextField(
        label: t.auth.email,
        hint: Some(t.auth.emailHint),
        icon: const Some(VxIcons.email),
        initialValue: email,
        keyboardType: TextInputType.emailAddress,
        autofillHints: const <String>[AutofillHints.email],
        autocorrect: false,
        onChanged: Some(context.read<ForgotPasswordCubit>().update),
        onBlue: true,
      ),
      ...failure.match(
        () => const <Widget>[],
        (AppFailure failure) => <Widget>[const SizedBox(height: VxSpacing.medium), FailureView(failure: failure)],
      ),
    ],
  );
}
