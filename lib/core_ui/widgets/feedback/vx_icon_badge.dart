import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxIconBadge extends StatelessWidget {
  const VxIconBadge({required this.icon, super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      width: 64,
      height: 64,
      decoration: const BoxDecoration(color: VxColors.blueSoft, shape: BoxShape.circle),
      child: Icon(icon, size: 28, color: VxColors.blue),
    ),
  );
}
