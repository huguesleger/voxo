import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxStatFigure extends StatelessWidget {
  const VxStatFigure({required this.value, required this.total, this.label = const None(), super.key});

  final int value;
  final int total;
  final Option<String> label;

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(
      children: <InlineSpan>[
        TextSpan(text: '$value', style: VxTextStyles.stat),
        TextSpan(
          text: label.match(() => ' / $total', (String label) => ' / $total $label'),
          style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
        ),
      ],
    ),
  );
}
