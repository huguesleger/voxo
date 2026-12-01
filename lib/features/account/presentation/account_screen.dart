import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/account/presentation/bloc/account_cubit.dart';
import 'package:voxo/features/account/presentation/widgets/account_profile_card.dart';
import 'package:voxo/features/account/presentation/widgets/account_actions.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<AccountCubit, AccountState>(
    builder: (BuildContext context, AccountState state) => VxPage(
      footer: switch (state) {
        AccountIdle() || AccountFailed() => const Some(AccountActions()),
        AccountSigningOut() || AccountDeleting() => const None(),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          VxTopBar(
            title: t.account.title,
            onBack: Navigator.of(context).canPop() ? Some(() => Navigator.of(context).maybePop()) : const None(),
          ),
          const SizedBox(height: VxSpacing.large),
          const AccountProfileCard(),
          ...switch (state) {
            AccountIdle() => const <Widget>[],
            AccountSigningOut() || AccountDeleting() => const <Widget>[SizedBox(height: VxSpacing.large), VxLoader()],
            AccountFailed(:final AppFailure failure) => <Widget>[
              const SizedBox(height: VxSpacing.medium),
              FailureView(failure: failure),
            ],
          },
        ],
      ),
    ),
  );
}
