import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxCheckChip extends StatelessWidget {
  const VxCheckChip({required this.label, required this.checked, super.key});

  final String label;
  final bool checked;

  @override
  Widget build(BuildContext context) {
    final VxTone tone = checked ? VxTone.mint : VxTone.neutral;
    return Semantics(
      checked: checked,
      child: DecoratedBox(
        decoration: BoxDecoration(color: tone.surface, borderRadius: VxRadius.tag),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: VxSpacing.small, vertical: VxSpacing.extraSmall),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(VxIcons.check, size: 12, color: tone.foreground),
              const SizedBox(width: VxSpacing.extraSmall),
              Text(label, style: VxTextStyles.tag.copyWith(color: tone.foreground)),
            ],
          ),
        ),
      ),
    );
  }
}
