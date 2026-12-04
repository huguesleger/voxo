import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class ClassCompletedProgress extends StatelessWidget {
  const ClassCompletedProgress({required this.written, super.key});

  final int written;

  @override
  Widget build(BuildContext context) => VxHeroPanel(
    children: <Widget>[
      Row(
        children: <Widget>[
          Expanded(
            child: Text(
              t.appreciations.completedProgress,
              style: VxTextStyles.itemTitle.copyWith(color: VxColors.onBlue),
            ),
          ),
          Text(
            t.appreciations.completedRatio(written: written, total: written),
            style: VxTextStyles.itemTitle.copyWith(color: VxColors.mint, fontWeight: FontWeight.w700),
          ),
        ],
      ),
      const VxProgressBar(value: 1, onBlue: true),
    ],
  );
}
