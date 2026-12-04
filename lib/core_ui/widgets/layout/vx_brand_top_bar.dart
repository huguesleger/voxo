import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

const double _logoHeight = 36;

class VxBrandTopBar extends StatelessWidget {
  const VxBrandTopBar({this.onBack = const None(), super.key});

  final Option<VoidCallback> onBack;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: VxSpacing.tapTarget + 6,
    child: Stack(
      alignment: Alignment.center,
      children: <Widget>[
        ...onBack.match(
          () => const <Widget>[],
          (VoidCallback back) => <Widget>[
            Align(
              alignment: Alignment.centerLeft,
              child: VxRoundIconButton(
                icon: VxIcons.back,
                style: VxRoundIconStyle.onBlue,
                size: VxSpacing.tapTarget + 6,
                onPressed: back,
              ),
            ),
          ],
        ),
        const VxLogo(height: _logoHeight, variant: VxLogoVariant.white),
      ],
    ),
  );
}
