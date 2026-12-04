import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/presentation/widgets/class_sheet.dart';
import 'package:voxo/features/classes/presentation/widgets/class_sheet_result.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';

class StudentsEditClassButton extends StatelessWidget {
  const StudentsEditClassButton({required this.schoolClass, super.key});

  final SchoolClass schoolClass;

  Future<void> _edit(BuildContext context) {
    final StudentsCubit cubit = context.read<StudentsCubit>();
    return VxBottomSheet.show<ClassSheetResult>(
      context,
      builder: (_) => ClassSheet(schoolClass: Some(schoolClass)),
    ).then(
      (ClassSheetResult? result) => Option<ClassSheetResult>.fromNullable(result).match(
        () {},
        (ClassSheetResult result) => switch (result) {
          ClassSheetSaved(:final draft) => unawaited(cubit.updateClass(draft)),
          ClassSheetDeleted() => context.mounted ? unawaited(_confirmDeletion(context, cubit)) : null,
        },
      ),
    );
  }

  Future<void> _confirmDeletion(BuildContext context, StudentsCubit cubit) => VxConfirmSheet.ask(
    context,
    title: t.students.deleteClassTitle(name: schoolClass.name),
    message: t.students.deleteClassMessage,
    confirmLabel: t.students.deleteClassConfirm,
    cancelLabel: t.students.cancel,
  ).then((bool confirmed) => confirmed ? cubit.deleteClass() : null);

  @override
  Widget build(BuildContext context) => VxRoundIconButton(
    icon: VxIcons.edit,
    style: VxRoundIconStyle.onBlue,
    size: VxSpacing.tapTarget + 6,
    tooltip: Some(t.classes.editClass),
    onPressed: () => _edit(context),
  );
}
