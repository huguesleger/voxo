import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/class_completion.dart';

class ClassCompletedMessage extends StatelessWidget {
  const ClassCompletedMessage({required this.completion, super.key});

  final ClassCompletion completion;

  @override
  Widget build(BuildContext context) {
    final TextStyle strong = VxTextStyles.body.copyWith(color: VxColors.onBlue, fontWeight: FontWeight.w700);
    final bool single = completion.written == 1;
    return Text.rich(
      TextSpan(
        children: <TextSpan>[
          TextSpan(text: single ? t.appreciations.completedStartSingle : t.appreciations.completedStart),
          TextSpan(
            text: single
                ? t.appreciations.completedCountSingle
                : t.appreciations.completedCount(count: completion.written),
            style: strong,
          ),
          TextSpan(text: t.appreciations.completedOf),
          TextSpan(text: completion.className, style: strong),
          TextSpan(text: single ? t.appreciations.completedEndSingle : t.appreciations.completedEnd),
        ],
      ),
      textAlign: TextAlign.center,
      style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
    );
  }
}
