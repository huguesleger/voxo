import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxTag extends StatelessWidget {
  const VxTag({required this.label, required this.tone, this.onBlue = false, super.key});

  final String label;
  final VxTone tone;
  final bool onBlue;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: onBlue ? VxColors.blueSurface : tone.surface,
      borderRadius: VxRadius.tag,
      border: onBlue ? Border.all(color: VxColors.onBlueFaint) : null,
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: VxSpacing.small, vertical: 3),
      child: Text(label, style: VxTextStyles.tag.copyWith(color: onBlue ? VxColors.onBlue : tone.foreground)),
    ),
  );
}
