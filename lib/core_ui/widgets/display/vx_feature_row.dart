import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxFeatureRow extends StatelessWidget {
  const VxFeatureRow({required this.icon, required this.title, required this.text, super.key});

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      VxIconTile(icon: icon, onBlue: true),
      const SizedBox(width: VxSpacing.fieldGap),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: VxTextStyles.itemTitle.copyWith(color: VxColors.onBlue)),
            const SizedBox(height: VxSpacing.extraSmall),
            Text(text, style: VxTextStyles.detail.copyWith(color: VxColors.onBlueMuted)),
          ],
        ),
      ),
    ],
  );
}
