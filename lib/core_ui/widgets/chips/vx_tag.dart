import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxTag extends StatelessWidget {
  const VxTag({required this.label, required this.tone, super.key});

  final String label;
  final VxTone tone;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(color: tone.surface, borderRadius: VxRadius.tag),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: VxSpacing.small, vertical: 3),
      child: Text(label, style: VxTextStyles.tag.copyWith(color: tone.foreground)),
    ),
  );
}
