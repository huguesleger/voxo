import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxFormCard extends StatelessWidget {
  const VxFormCard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: VxColors.surface,
      borderRadius: VxRadius.highlight,
      boxShadow: VxShadows.floating,
    ),
    child: Theme(
      data: Theme.of(context).copyWith(
        inputDecorationTheme: Theme.of(context).inputDecorationTheme.copyWith(fillColor: VxColors.background),
      ),
      child: Padding(padding: const EdgeInsets.all(VxSpacing.pageGutter), child: child),
    ),
  );
}
