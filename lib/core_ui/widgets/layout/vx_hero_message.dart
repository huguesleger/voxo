import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxHeroMessage extends StatelessWidget {
  const VxHeroMessage({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: TextAlign.center,
    style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
  );
}
