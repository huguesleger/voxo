import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxLinkPrompt extends StatelessWidget {
  const VxLinkPrompt({
    required this.prompt,
    required this.action,
    required this.onPressed,
    this.onBlue = false,
    super.key,
  });

  final String prompt;
  final String action;
  final VoidCallback onPressed;
  final bool onBlue;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      Flexible(
        child: Text(prompt, style: VxTextStyles.detail.copyWith(color: onBlue ? VxColors.onBlueMuted : null)),
      ),
      TextButton(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, VxSpacing.tapTarget),
          foregroundColor: onBlue ? VxColors.mint : null,
        ),
        onPressed: onPressed,
        child: Text(action),
      ),
    ],
  );
}
