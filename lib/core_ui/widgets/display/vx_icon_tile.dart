import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxIconTile extends StatelessWidget {
  const VxIconTile({required this.icon, this.tone = VxTone.mint, this.onBlue = false, super.key});

  final IconData icon;
  final VxTone tone;
  final bool onBlue;

  @override
  Widget build(BuildContext context) => Container(
    width: 36,
    height: 36,
    decoration: BoxDecoration(
      color: onBlue ? tone.strong.withValues(alpha: 0.18) : tone.surface,
      borderRadius: VxRadius.tag,
    ),
    child: Icon(icon, size: 18, color: onBlue ? tone.strong : tone.foreground),
  );
}
