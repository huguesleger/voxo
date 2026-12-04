import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/class_completion.dart';
import 'package:voxo/features/appreciations/presentation/widgets/class_completed_actions.dart';
import 'package:voxo/features/appreciations/presentation/widgets/class_completed_message.dart';
import 'package:voxo/features/appreciations/presentation/widgets/class_completed_progress.dart';
import 'package:voxo/features/appreciations/presentation/widgets/class_completed_top_bar.dart';

class ClassCompletedScreen extends StatelessWidget {
  const ClassCompletedScreen({required this.completion, super.key});

  final ClassCompletion completion;

  @override
  Widget build(BuildContext context) => VxHeroPage(
    footer: Some(ClassCompletedActions(completion: completion)),
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ClassCompletedTopBar(completion: completion),
          const SizedBox(height: VxSpacing.large),
          VxHeroIntro(
            illustration: Assets.illustrations.classCompleted,
            illustrationHeight: 210,
            title: t.appreciations.completedTitle,
            message: ClassCompletedMessage(completion: completion),
          ),
          const SizedBox(height: VxSpacing.extraLarge),
          ClassCompletedProgress(written: completion.written),
        ],
      ),
    ),
  );
}
