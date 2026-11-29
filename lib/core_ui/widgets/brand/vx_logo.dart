import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxLogo extends StatelessWidget {
  const VxLogo({this.height = 28, this.variant = VxLogoVariant.blue, super.key});

  final double height;
  final VxLogoVariant variant;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Voxo',
    image: true,
    excludeSemantics: true,
    child: switch (variant) {
      VxLogoVariant.blue => Assets.logo.voxoLogoBleu.svg(height: height),
      VxLogoVariant.white => Assets.logo.voxoLogoBlanc.svg(height: height),
    },
  );
}
