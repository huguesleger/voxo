import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxAvatar extends StatelessWidget {
  const VxAvatar({required this.initials, this.tone = VxTone.mint, this.size = VxSpacing.avatar, super.key});

  final String initials;
  final VxTone tone;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: tone.surface, shape: BoxShape.circle),
      child: Text(
        initials,
        style: VxTextStyles.tag.copyWith(color: tone.foreground, fontSize: size * 0.3),
      ),
    ),
  );
}
