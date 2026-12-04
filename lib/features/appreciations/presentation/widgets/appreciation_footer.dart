import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/appreciations/presentation/bloc/validation_result.dart';
import 'package:voxo/features/appreciations/presentation/class_completion.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';

class AppreciationFooter extends StatelessWidget {
  const AppreciationFooter({required this.editing, super.key});

  final AppreciationEditing editing;

  @override
  Widget build(BuildContext context) {
    final AppreciationCubit cubit = context.read<AppreciationCubit>();
    final NavigatorState navigator = Navigator.of(context);
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    void showSaved() => VxToast.showOn(
      messenger,
      title: t.appreciations.savedToast,
      icon: VxIcons.check,
      subtitle: Some(
        t.appreciations.savedToastDetail(
          name: studentFullName(editing.current),
          schoolClass: editing.schoolClass.name,
        ),
      ),
    );
    void showDraftKept() => editing.text.trim().isEmpty
        ? null
        : VxToast.showOn(
            messenger,
            title: t.appreciations.draftKept,
            icon: VxIcons.edit,
            tone: VxTone.blue,
            subtitle: Some(t.appreciations.draftKeptDetail),
          );
    final ClassCompletedPageRoute completed = ClassCompletedPageRoute(
      $extra: ClassCompletion(
        year: editing.year.id,
        schoolClass: editing.schoolClass.id,
        className: editing.schoolClass.name,
        period: editing.year.activePeriod,
        written: editing.students.length,
      ),
    );
    final Option<Student> next = neighbour(editing.students, editing.current.id, 1);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        VxActionBar(
          title: next.match(() => t.appreciations.validateLast, (_) => t.appreciations.validate),
          subtitle: Some(
            next.match(
              () => t.appreciations.lastStudent,
              (Student student) => t.appreciations.nextStudent(name: studentFullName(student)),
            ),
          ),
          icon: next.match(() => VxIcons.check, (_) => VxIcons.forward),
          enabled: editing.text.trim().isNotEmpty,
          onPressed: () => unawaited(
            cubit.validateAndNext().then(
              (ValidationResult result) => switch (result) {
                ValidationResult.nextStudent => Future<void>.sync(showSaved),
                ValidationResult.lastStudent => navigator.maybePop().then((_) => showSaved()),
                ValidationResult.classCompleted when context.mounted => GoRouter.of(
                  context,
                ).pushReplacement<void>(completed.location, extra: completed.$extra),
                ValidationResult.classCompleted => Future<void>.value(),
              },
            ),
          ),
        ),
        TextButton(
          onPressed: () => next.match(
            () => cubit.keepDraft().then((_) => navigator.maybePop()).then((_) => showDraftKept()),
            (_) => cubit.next().then((_) => showDraftKept()),
          ),
          child: Text(t.appreciations.skip),
        ),
      ],
    );
  }
}
