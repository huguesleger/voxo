import 'package:flutter/material.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';

const double _logoHeight = 36;

class AuthTopBar extends StatelessWidget {
  const AuthTopBar({super.key});

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: <Widget>[
      Align(
        alignment: Alignment.centerLeft,
        child: VxRoundIconButton(
          icon: VxIcons.back,
          style: VxRoundIconStyle.onBlue,
          size: VxSpacing.tapTarget + 6,
          onPressed: () => const WelcomePageRoute().go(context),
        ),
      ),
      const VxLogo(height: _logoHeight, variant: VxLogoVariant.white),
    ],
  );
}
