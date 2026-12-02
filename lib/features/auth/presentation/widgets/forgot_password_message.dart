import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class ForgotPasswordMessage extends StatelessWidget {
  const ForgotPasswordMessage({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: TextAlign.center,
    style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
  );
}
