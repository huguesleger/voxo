import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxCard extends StatelessWidget {
  const VxCard({required this.child, this.padding = const EdgeInsets.all(VxSpacing.medium), super.key});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: VxColors.surface,
      borderRadius: VxRadius.card,
      border: Border.fromBorderSide(BorderSide(color: VxColors.line)),
    ),
    child: Padding(padding: padding, child: child),
  );
}
