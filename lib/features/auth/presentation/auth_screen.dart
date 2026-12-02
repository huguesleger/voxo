import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_actions.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_body.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_intro.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_top_bar.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<AuthCubit, AuthState>(
    builder: (BuildContext context, AuthState state) => VxHeroPage(
      footer: switch (state) {
        AuthEditing(:final AuthDraft draft) || AuthFailed(:final AuthDraft draft) => Some(AuthActions(draft: draft)),
        AuthSubmitting() || Authenticated() => const None(),
      },
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const AuthTopBar(),
            const SizedBox(height: VxSpacing.large),
            AuthIntro(mode: context.read<AuthCubit>().mode),
            const SizedBox(height: VxSpacing.extraLarge),
            AuthBody(state: state),
          ],
        ),
      ),
    ),
  );
}
