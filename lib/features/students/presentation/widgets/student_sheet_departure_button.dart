import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet_result.dart';

class StudentSheetDepartureButton extends StatelessWidget {
  const StudentSheetDepartureButton({required this.archived, super.key});

  final bool archived;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () => Navigator.of(
      context,
    ).pop<StudentSheetResult>(archived ? const StudentSheetRestored() : const StudentSheetArchived()),
    child: Text(archived ? t.students.restore : t.students.archive),
  );
}
