import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/class_completion.dart';
import 'package:voxo/features/school_years/presentation/period_label.dart';

class ClassCompletedTopBar extends StatelessWidget {
  const ClassCompletedTopBar({required this.completion, super.key});

  final ClassCompletion completion;

  @override
  Widget build(BuildContext context) => VxCloseTopBar(
    title: t.appreciations.caption(schoolClass: completion.className, period: periodLabel(completion.period)),
    closeLabel: t.appreciations.close,
    onClose: () => Navigator.of(context).pop(),
  );
}
