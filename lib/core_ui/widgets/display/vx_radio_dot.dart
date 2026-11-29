import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxRadioDot extends StatelessWidget {
  const VxRadioDot({required this.selected, super.key});

  final bool selected;

  @override
  Widget build(BuildContext context) => Container(
    width: 20,
    height: 20,
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: selected ? VxColors.blue : VxColors.placeholder, width: 1.5),
    ),
    child: selected
        ? const DecoratedBox(
            decoration: BoxDecoration(color: VxColors.mint, shape: BoxShape.circle),
          )
        : null,
  );
}
