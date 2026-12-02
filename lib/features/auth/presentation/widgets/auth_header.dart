import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/auth_mode.dart';

const double _logoHeight = 56;

class AuthHeader extends StatelessWidget {
  const AuthHeader({required this.mode, super.key});

  final AuthMode mode;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Row(
        children: <Widget>[
          VxRoundIconButton(
            icon: VxIcons.back,
            style: VxRoundIconStyle.onBlue,
            size: VxSpacing.tapTarget + 6,
            onPressed: () => const WelcomePageRoute().go(context),
          ),
        ],
      ),
      const SizedBox(height: VxSpacing.large),
      const Center(
        child: VxLogo(height: _logoHeight, variant: VxLogoVariant.white),
      ),
      const SizedBox(height: VxSpacing.large),
      Text(
        switch (mode) {
          SignInMode() => t.auth.signInSubtitle,
          RegisterMode() => t.auth.registerSubtitle,
        },
        textAlign: TextAlign.center,
        style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
      ),
    ],
  );
}
