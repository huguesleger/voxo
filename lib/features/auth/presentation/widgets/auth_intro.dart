import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_mode.dart';

class AuthIntro extends StatelessWidget {
  const AuthIntro({required this.mode, super.key});

  final AuthMode mode;

  @override
  Widget build(BuildContext context) {
    final (SvgGenImage illustration, String title, String subtitle) = switch (mode) {
      SignInMode() => (Assets.illustrations.signIn, t.auth.signInTitle, t.auth.signInSubtitle),
      RegisterMode() => (Assets.illustrations.createAccount, t.auth.registerTitle, t.auth.registerSubtitle),
    };
    return VxHeroIntro(
      illustration: illustration,
      title: title,
      message: VxHeroMessage(text: subtitle),
    );
  }
}
