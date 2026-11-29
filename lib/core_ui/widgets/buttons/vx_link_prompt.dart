import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxLinkPrompt extends StatelessWidget {
  const VxLinkPrompt({required this.prompt, required this.action, required this.onPressed, super.key});

  final String prompt;
  final String action;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      Flexible(child: Text(prompt, style: VxTextStyles.detail)),
      TextButton(
        style: TextButton.styleFrom(minimumSize: const Size(0, VxSpacing.tapTarget)),
        onPressed: onPressed,
        child: Text(action),
      ),
    ],
  );
}
