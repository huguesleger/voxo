import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class ExportTopBar extends StatelessWidget {
  const ExportTopBar({super.key});

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      VxRoundIconButton(
        icon: VxIcons.back,
        style: VxRoundIconStyle.onBlue,
        size: VxSpacing.tapTarget + 6,
        onPressed: () => Navigator.of(context).maybePop(),
      ),
    ],
  );
}
