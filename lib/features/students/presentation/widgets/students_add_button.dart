import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet_result.dart';

class StudentsAddButton extends StatelessWidget {
  const StudentsAddButton({super.key});

  Future<void> _open(BuildContext context) {
    final StudentsCubit cubit = context.read<StudentsCubit>();
    return VxBottomSheet.show<StudentSheetResult>(context, builder: (_) => const StudentSheet(student: None())).then(
      (StudentSheetResult? result) => Option<StudentSheetResult>.fromNullable(result).match(
        () {},
        (StudentSheetResult result) => switch (result) {
          StudentSheetSaved(:final draft) => cubit.addStudent(draft),
          StudentSheetArchived() || StudentSheetRestored() || StudentSheetDeleted() => null,
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: () => _open(context),
    icon: const Icon(VxIcons.add, size: 16),
    label: Text(t.students.add),
  );
}
