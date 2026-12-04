import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/class_completion.dart';

class ClassCompletedActions extends StatelessWidget {
  const ClassCompletedActions({required this.completion, super.key});

  final ClassCompletion completion;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      FilledButton.icon(
        style: VxTheme.mintButton,
        onPressed: () => ExportPageRoute(
          yearId: completion.year.value,
          classId: completion.schoolClass.value,
        ).pushReplacement(context),
        icon: const Icon(VxIcons.download),
        label: Text(t.appreciations.completedExport(schoolClass: completion.className)),
      ),
      const SizedBox(height: VxSpacing.small),
      TextButton(
        style: VxTheme.onBlueTextButton,
        onPressed: () => const ClassesPageRoute().go(context),
        child: Text(t.appreciations.completedBack),
      ),
    ],
  );
}
