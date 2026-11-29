import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class LaunchScreen extends StatelessWidget {
  const LaunchScreen({super.key});

  @override
  Widget build(BuildContext context) => const VxHeroPage(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Center(child: VxLogo(height: 44, variant: VxLogoVariant.white)),
        SizedBox(height: VxSpacing.extraLarge),
        VxLoader(onBlue: true),
      ],
    ),
  );
}
