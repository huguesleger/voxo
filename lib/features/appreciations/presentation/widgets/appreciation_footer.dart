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
          onPressed: () {
            final GoRouter router = GoRouter.of(context);
            unawaited(
              cubit.validateAndNext().then(
                (ValidationResult result) => switch (result) {
                  ValidationResult.nextStudent => Future<void>.value(),
                  ValidationResult.lastStudent => navigator.maybePop(),
                  ValidationResult.classCompleted => router.pushReplacement<void>(
                    completed.location,
                    extra: completed.$extra,
                  ),
                },
              ),
            );
          },
        ),
        TextButton(
          onPressed: () => next.match(
            () => cubit.keepDraft().then((_) => navigator.maybePop()),
            (_) => cubit.next(),
          ),
          child: Text(t.appreciations.skip),
        ),
      ],
    );
  }
}
