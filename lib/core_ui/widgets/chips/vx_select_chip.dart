import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxSelectChip extends StatelessWidget {
  const VxSelectChip({required this.label, required this.onPressed, this.onBlue = false, super.key});

  final String label;
  final VoidCallback onPressed;
  final bool onBlue;

  @override
  Widget build(BuildContext context) => Material(
    color: onBlue ? VxColors.blueSurface : VxColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: VxRadius.pill,
      side: onBlue ? BorderSide.none : const BorderSide(color: VxColors.line),
    ),
    child: InkWell(
      customBorder: const StadiumBorder(),
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: VxSpacing.fieldGap, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(label, style: VxTextStyles.tag.copyWith(color: onBlue ? VxColors.onBlue : VxColors.blue)),
            const SizedBox(width: VxSpacing.extraSmall),
            Icon(VxIcons.dropdown, size: 14, color: onBlue ? VxColors.onBlue : VxColors.blue),
          ],
        ),
      ),
    ),
  );
}
