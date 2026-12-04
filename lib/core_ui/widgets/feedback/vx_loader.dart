import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxLoader extends StatelessWidget {
  const VxLoader({this.onBlue = false, this.width = 72, super.key});

  final bool onBlue;
  final double width;

  static const Duration minDuration = Duration(milliseconds: 300);

  static const List<Color> _onBlueDots = <Color>[VxColors.mint, VxColors.onBlueMuted, VxColors.onBlue];

  static LottieDelegates _onBlueDelegates() => LottieDelegates(
    values: <ValueDelegate<Object?>>[
      for (final (int index, Color color) in _onBlueDots.indexed)
        ValueDelegate.color(<String>['dots', 'dot_$index', '**'], value: color),
    ],
  );

  @override
  Widget build(BuildContext context) => Center(
    child: Assets.loader.voxoDotsLoader.lottie(
      width: width,
      fit: BoxFit.contain,
      animate: !MediaQuery.disableAnimationsOf(context),
      delegates: onBlue ? _onBlueDelegates() : null,
    ),
  );
}
