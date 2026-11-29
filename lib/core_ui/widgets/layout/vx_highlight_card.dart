import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxHighlightCard extends StatelessWidget {
  const VxHighlightCard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(color: VxColors.blue, borderRadius: VxRadius.highlight),
    child: Padding(padding: const EdgeInsets.all(VxSpacing.medium), child: child),
  );
}
