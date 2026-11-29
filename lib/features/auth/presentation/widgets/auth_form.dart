import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_fields.dart';

class AuthForm extends StatelessWidget {
  const AuthForm({required this.draft, required this.failure, super.key});

  final AuthDraft draft;
  final Option<AppFailure> failure;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      AuthFields(draft: draft),
      ...failure.match(
        () => const <Widget>[],
        (AppFailure failure) => <Widget>[const SizedBox(height: VxSpacing.medium), FailureView(failure: failure)],
      ),
    ],
  );
}
