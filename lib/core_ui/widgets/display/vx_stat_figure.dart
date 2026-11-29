import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxStatFigure extends StatelessWidget {
  const VxStatFigure({required this.value, required this.total, super.key});

  final int value;
  final int total;

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(
      children: <InlineSpan>[
        TextSpan(text: '$value', style: VxTextStyles.stat),
        TextSpan(
          text: ' / $total',
          style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
        ),
      ],
    ),
  );
}
