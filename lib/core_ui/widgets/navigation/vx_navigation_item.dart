import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxNavigationItem extends StatelessWidget {
  const VxNavigationItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    label: label,
    excludeSemantics: true,
    child: InkWell(
      onTap: onTap,
      borderRadius: VxRadius.pill,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        height: VxSpacing.navigationItem,
        constraints: const BoxConstraints(minWidth: VxSpacing.navigationItem),
        padding: EdgeInsets.symmetric(horizontal: selected ? 18 : 0),
        decoration: BoxDecoration(color: selected ? VxColors.blue : Colors.transparent, borderRadius: VxRadius.pill),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(icon, size: 22, color: selected ? VxColors.onBlue : VxColors.secondaryText),
            if (selected) ...<Widget>[
              const SizedBox(width: VxSpacing.small),
              Text(label, maxLines: 1, style: VxTextStyles.navigation.copyWith(color: VxColors.onBlue, fontSize: 13)),
            ],
          ],
        ),
      ),
    ),
  );
}
