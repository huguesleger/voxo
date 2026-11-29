import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxBadgeTile extends StatelessWidget {
  const VxBadgeTile({required this.label, this.tone = VxTone.blue, super.key});

  final String label;
  final VxTone tone;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      width: VxSpacing.badgeTile,
      height: VxSpacing.badgeTile,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: tone.surface, borderRadius: VxRadius.tile),
      child: Text(label, style: VxTextStyles.itemTitle.copyWith(color: tone.foreground)),
    ),
  );
}
