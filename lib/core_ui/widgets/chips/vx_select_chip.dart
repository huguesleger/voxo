import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxSelectChip extends StatelessWidget {
  const VxSelectChip({required this.label, required this.onPressed, super.key});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Material(
    color: VxColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: VxRadius.pill,
      side: BorderSide(color: VxColors.line),
    ),
    child: InkWell(
      customBorder: const StadiumBorder(),
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: VxSpacing.fieldGap, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(label, style: VxTextStyles.tag.copyWith(color: VxColors.blue)),
            const SizedBox(width: VxSpacing.extraSmall),
            const Icon(VxIcons.dropdown, size: 14, color: VxColors.blue),
          ],
        ),
      ),
    ),
  );
}
