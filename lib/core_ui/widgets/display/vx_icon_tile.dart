import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxIconTile extends StatelessWidget {
  const VxIconTile({required this.icon, this.tone = VxTone.mint, super.key});

  final IconData icon;
  final VxTone tone;

  @override
  Widget build(BuildContext context) => Container(
    width: 36,
    height: 36,
    decoration: BoxDecoration(color: tone.surface, borderRadius: VxRadius.tag),
    child: Icon(icon, size: 18, color: tone.foreground),
  );
}
