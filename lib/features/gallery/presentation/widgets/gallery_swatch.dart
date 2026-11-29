import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class GallerySwatch extends StatelessWidget {
  const GallerySwatch({required this.color, super.key});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 44,
    height: 44,
    decoration: BoxDecoration(
      color: color,
      borderRadius: VxRadius.tile,
      border: Border.all(color: VxColors.line),
    ),
  );
}
