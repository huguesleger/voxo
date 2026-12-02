import 'package:flutter/material.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/account/presentation/bloc/account_cubit.dart';
import 'package:voxo/features/account/presentation/widgets/account_delete_button.dart';
import 'package:voxo/features/account/presentation/widgets/account_sign_out_button.dart';

class AccountContent extends StatelessWidget {
  const AccountContent({required this.state, super.key});

  final AccountState state;

  @override
  Widget build(BuildContext context) => switch (state) {
    AccountSigningOut() || AccountDeleting() => const VxLoader(),
    AccountIdle() || AccountFailed() => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ...switch (state) {
          AccountFailed(:final AppFailure failure) => <Widget>[
            FailureView(failure: failure),
            const SizedBox(height: VxSpacing.medium),
          ],
          AccountIdle() || AccountSigningOut() || AccountDeleting() => const <Widget>[],
        },
        VxSectionTitle(title: t.account.session),
        const AccountSignOutButton(),
        const SizedBox(height: VxSpacing.large),
        VxSectionTitle(title: t.account.dangerZone),
        const AccountDeleteButton(),
      ],
    ),
  };
}
