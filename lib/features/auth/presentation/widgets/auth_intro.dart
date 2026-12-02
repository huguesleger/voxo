import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_mode.dart';

const double _illustrationHeight = 180;

class AuthIntro extends StatelessWidget {
  const AuthIntro({required this.mode, super.key});

  final AuthMode mode;

  @override
  Widget build(BuildContext context) {
    final (SvgGenImage illustration, String title, String subtitle) = switch (mode) {
      SignInMode() => (Assets.illustrations.signIn, t.auth.signInTitle, t.auth.signInSubtitle),
      RegisterMode() => (Assets.illustrations.createAccount, t.auth.registerTitle, t.auth.registerSubtitle),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Center(
          child: ExcludeSemantics(child: illustration.svg(height: _illustrationHeight)),
        ),
        const SizedBox(height: VxSpacing.large),
        Semantics(
          header: true,
          child: Text(title, textAlign: TextAlign.center, style: VxTextStyles.display),
        ),
        const SizedBox(height: VxSpacing.small),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
        ),
      ],
    );
  }
}
