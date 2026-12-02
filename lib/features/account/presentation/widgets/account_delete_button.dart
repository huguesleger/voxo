import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/account/presentation/bloc/account_cubit.dart';
import 'package:voxo/features/account/presentation/widgets/account_delete_sheet.dart';

class AccountDeleteButton extends StatelessWidget {
  const AccountDeleteButton({super.key});

  Future<void> _confirm(BuildContext context) {
    final AccountCubit cubit = context.read<AccountCubit>();
    return VxBottomSheet.show<String>(context, builder: (_) => const AccountDeleteSheet()).then(
      (String? password) => Option<String>.fromNullable(password).match(() {}, cubit.deleteAccount),
    );
  }

  @override
  Widget build(BuildContext context) => VxActionCard(
    icon: VxIcons.delete,
    title: t.account.deleteTitle,
    subtitle: t.account.deleteDetail,
    danger: true,
    onPressed: () => _confirm(context),
  );
}
