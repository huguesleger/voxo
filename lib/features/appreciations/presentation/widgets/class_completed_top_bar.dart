import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/class_completion.dart';
import 'package:voxo/features/school_years/presentation/period_label.dart';

class ClassCompletedTopBar extends StatelessWidget {
  const ClassCompletedTopBar({required this.completion, super.key});

  final ClassCompletion completion;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: VxSpacing.tapTarget + 6,
    child: Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Align(
          alignment: Alignment.centerLeft,
          child: VxRoundIconButton(
            icon: VxIcons.close,
            style: VxRoundIconStyle.onBlue,
            size: VxSpacing.tapTarget + 6,
            tooltip: Some(t.appreciations.close),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: VxSpacing.tapTarget + VxSpacing.medium),
          child: Text(
            t.appreciations.caption(schoolClass: completion.className, period: periodLabel(completion.period)),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: VxTextStyles.detail.copyWith(color: VxColors.onBlueMuted, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    ),
  );
}
