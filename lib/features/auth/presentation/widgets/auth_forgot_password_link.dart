import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';

class AuthForgotPasswordLink extends StatelessWidget {
  const AuthForgotPasswordLink({super.key});

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerRight,
    child: TextButton(
      style: TextButton.styleFrom(
        foregroundColor: VxColors.mint,
        minimumSize: const Size(0, VxSpacing.tapTarget),
      ),
      onPressed: () => const ForgotPasswordPageRoute().push<void>(context),
      child: Text(t.auth.forgotPassword),
    ),
  );
}
