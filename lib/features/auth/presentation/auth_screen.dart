import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_mode.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_actions.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_card.dart';
import 'package:voxo/features/auth/presentation/widgets/auth_header.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthMode mode = context.read<AuthCubit>().mode;
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (BuildContext context, AuthState state) => VxBandPage(
        footer: switch (state) {
          AuthEditing(:final AuthDraft draft) || AuthFailed(:final AuthDraft draft) => Some(AuthActions(draft: draft)),
          AuthSubmitting() || Authenticated() => const None(),
        },
        header: AuthHeader(mode: mode),
        overlap: Some(AuthCard(mode: mode, state: state)),
        child: const SizedBox.shrink(),
      ),
    );
  }
}
