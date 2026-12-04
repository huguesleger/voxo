import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet_result.dart';

class AppreciationEditStudentButton extends StatelessWidget {
  const AppreciationEditStudentButton({required this.editing, super.key});

  final AppreciationEditing editing;

  Future<void> _edit(BuildContext context) {
    final AppreciationCubit cubit = context.read<AppreciationCubit>();
    final NavigatorState navigator = Navigator.of(context);
    return VxBottomSheet.show<StudentSheetResult>(
      context,
      builder: (_) => StudentSheet(student: Some(editing.current)),
    ).then(
      (StudentSheetResult? result) => Option<StudentSheetResult>.fromNullable(result).match(
        () {},
        (StudentSheetResult result) => switch (result) {
          StudentSheetSaved(:final draft) => unawaited(cubit.updateStudent(draft)),
          StudentSheetArchived() => _leave(navigator, cubit.setArchived(archived: true)),
          StudentSheetRestored() => unawaited(cubit.setArchived(archived: false)),
          StudentSheetDeleted() => context.mounted ? unawaited(_delete(context)) : null,
        },
      ),
    );
  }

  Future<void> _delete(BuildContext context) {
    final AppreciationCubit cubit = context.read<AppreciationCubit>();
    final NavigatorState navigator = Navigator.of(context);
    return VxConfirmSheet.ask(
      context,
      title: t.students.deleteTitle(name: studentFullName(editing.current)),
      message: t.students.deleteMessage,
      confirmLabel: t.students.deleteConfirm,
      cancelLabel: t.students.cancel,
    ).then((bool confirmed) => confirmed ? _leave(navigator, cubit.deleteStudent()) : null);
  }

  void _leave(NavigatorState navigator, Future<void> write) {
    unawaited(write);
    unawaited(navigator.maybePop());
  }

  @override
  Widget build(BuildContext context) => Center(
    child: TextButton.icon(
      onPressed: () => _edit(context),
      icon: const Icon(VxIcons.edit, size: 16),
      label: Text(t.students.edit),
    ),
  );
}
