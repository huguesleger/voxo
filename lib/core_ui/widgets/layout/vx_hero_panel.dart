import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxHeroPanel extends StatelessWidget {
  const VxHeroPanel({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: VxColors.blueSurface,
      borderRadius: VxRadius.highlight,
      border: Border.all(color: VxColors.onBlueFaint.withValues(alpha: 0.5)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(VxSpacing.large),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: VxSpacing.large,
        children: children,
      ),
    ),
  );
}
