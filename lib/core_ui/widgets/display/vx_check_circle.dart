import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxCheckCircle extends StatelessWidget {
  const VxCheckCircle({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: VxSpacing.statusIcon,
    height: VxSpacing.statusIcon,
    decoration: const BoxDecoration(color: VxColors.mintSoft, shape: BoxShape.circle),
    child: const Icon(VxIcons.check, size: 16, color: VxColors.mintDeep),
  );
}
