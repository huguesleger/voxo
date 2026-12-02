import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/domain/app_version.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/account/presentation/bloc/account_cubit.dart';
import 'package:voxo/features/account/presentation/widgets/account_content.dart';
import 'package:voxo/features/account/presentation/widgets/account_header.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({required this.version, super.key});

  final AppVersion version;

  @override
  Widget build(BuildContext context) => BlocBuilder<AccountCubit, AccountState>(
    builder: (BuildContext context, AccountState state) => VxBandPage(
      header: const AccountHeader(),
      footer: Some(
        Text(
          t.account.version(version: version.value),
          textAlign: TextAlign.center,
          style: VxTextStyles.detail.copyWith(color: VxColors.placeholder),
        ),
      ),
      child: AccountContent(state: state),
    ),
  );
}
