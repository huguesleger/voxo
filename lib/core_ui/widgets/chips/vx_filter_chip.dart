import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxFilterChip extends StatelessWidget {
  const VxFilterChip({required this.label, required this.selected, required this.onSelected, super.key});

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    button: true,
    child: Material(
      color: selected ? VxColors.blue : VxColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: VxRadius.pill,
        side: BorderSide(color: selected ? VxColors.blue : VxColors.line),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onSelected,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: VxSpacing.fieldGap, vertical: VxSpacing.small),
          child: Text(label, style: VxTextStyles.chip.copyWith(color: selected ? VxColors.onBlue : VxColors.blue)),
        ),
      ),
    ),
  );
}
