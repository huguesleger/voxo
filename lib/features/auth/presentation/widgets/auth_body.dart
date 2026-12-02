import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_form.dart';

class AuthBody extends StatelessWidget {
  const AuthBody({required this.state, super.key});

  final AuthState state;

  @override
  Widget build(BuildContext context) => switch (state) {
    AuthEditing(:final AuthDraft draft) => AuthForm(draft: draft, failure: const None()),
    AuthFailed(:final AuthDraft draft, :final AppFailure failure) => AuthForm(draft: draft, failure: Some(failure)),
    AuthSubmitting() || Authenticated() => const Padding(
      padding: EdgeInsets.all(VxSpacing.extraLarge),
      child: VxLoader(onBlue: true),
    ),
  };
}
