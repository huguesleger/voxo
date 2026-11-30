import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/account/presentation/widgets/account_delete_button.dart';
import 'package:voxo/features/account/presentation/widgets/account_sign_out_button.dart';

class AccountActions extends StatelessWidget {
  const AccountActions({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      AccountSignOutButton(),
      SizedBox(height: VxSpacing.small),
      AccountDeleteButton(),
    ],
  );
}
