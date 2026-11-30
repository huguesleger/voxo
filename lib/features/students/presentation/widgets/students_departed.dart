import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/presentation/widgets/students_list.dart';

class StudentsDeparted extends StatelessWidget {
  const StudentsDeparted({required this.location, required this.students, super.key});

  final ClassLocation location;

  final List<Student> students;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: VxSpacing.large),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        VxSectionTitle(title: t.students.departed),
        StudentsList(location: location, students: students),
      ],
    ),
  );
}
