import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/session/presentation/bloc/session_cubit.dart';

class AccountProfileCard extends StatelessWidget {
  const AccountProfileCard({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<SessionCubit, SessionState>(
    builder: (BuildContext context, SessionState state) => switch (state) {
      SignedIn(:final Account account) => VxListCard(
        title: account.name.getOrElse(() => t.account.noName),
        subtitle: Some(account.email),
        leading: Some(VxAvatar(initials: account.initials, tone: VxTone.blue, size: VxSpacing.avatarLarge)),
      ),
      SessionUnknown() || SignedOut() => const SizedBox.shrink(),
    },
  );
}
