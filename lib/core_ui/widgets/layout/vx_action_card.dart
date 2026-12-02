import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxActionCard extends StatelessWidget {
  const VxActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onPressed,
    this.danger = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onPressed;
  final bool danger;

  @override
  Widget build(BuildContext context) => Material(
    color: VxColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: VxRadius.card,
      side: BorderSide(color: danger ? VxColors.errorSoft : VxColors.line, width: danger ? 1.5 : 1),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(VxSpacing.medium),
        child: Row(
          children: <Widget>[
            Container(
              width: VxSpacing.badgeTile,
              height: VxSpacing.badgeTile,
              decoration: BoxDecoration(
                color: danger ? VxColors.errorSoft : VxColors.blueSoft,
                borderRadius: VxRadius.tile,
              ),
              child: Icon(icon, size: 20, color: danger ? VxColors.error : VxColors.blue),
            ),
            const SizedBox(width: VxSpacing.fieldGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: VxTextStyles.itemTitle.copyWith(color: danger ? VxColors.error : VxColors.ink)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: VxTextStyles.detail),
                ],
              ),
            ),
            const SizedBox(width: VxSpacing.small),
            const Icon(VxIcons.chevron, size: 18, color: VxColors.placeholder),
          ],
        ),
      ),
    ),
  );
}
