import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/account/presentation/bloc/account_cubit.dart';

class AccountSignOutButton extends StatelessWidget {
  const AccountSignOutButton({super.key});

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: context.read<AccountCubit>().signOut,
    icon: const Icon(VxIcons.signOut, size: 18),
    label: Text(t.account.signOut),
  );
}
