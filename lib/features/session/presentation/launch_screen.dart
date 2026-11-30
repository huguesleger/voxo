import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:voxo/core_ui/core_ui.dart';

const double _logoHeight = 58;

class LaunchScreen extends StatelessWidget {
  const LaunchScreen({super.key});

  @override
  Widget build(BuildContext context) => const AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: ColoredBox(
      color: VxColors.blue,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Center(
            child: VxLogo(height: _logoHeight, variant: VxLogoVariant.white),
          ),
          Center(
            child: Padding(
              padding: EdgeInsets.only(top: _logoHeight + VxSpacing.extraLarge * 2),
              child: VxLoader(onBlue: true),
            ),
          ),
        ],
      ),
    ),
  );
}
