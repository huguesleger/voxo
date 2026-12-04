import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/account/presentation/account_bone_mock.dart';
import 'package:voxo/features/account/presentation/widgets/account_profile.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/session/presentation/bloc/session_cubit.dart';

class AccountHeader extends StatelessWidget {
  const AccountHeader({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      if (Navigator.of(context).canPop()) ...<Widget>[
        Row(
          children: <Widget>[
            VxRoundIconButton(
              icon: VxIcons.back,
              style: VxRoundIconStyle.onBlue,
              size: VxSpacing.tapTarget + 6,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ],
        ),
        const SizedBox(height: VxSpacing.large),
      ],
      Semantics(header: true, child: Text(t.account.title, style: VxTextStyles.display)),
      BlocBuilder<SessionCubit, SessionState>(
        builder: (BuildContext context, SessionState state) => switch (state) {
          SignedIn(:final Account account) => AccountProfile(account: account),
          SessionUnknown() || SignedOut() => const VxSkeletonizer(
            onBlue: true,
            child: AccountProfile(account: accountBoneMock),
          ),
        },
      ),
    ],
  );
}
