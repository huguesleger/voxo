import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/presentation/widgets/students_student_card.dart';

class StudentsList extends StatelessWidget {
  const StudentsList({required this.location, required this.students, required this.appreciations, super.key});

  final ClassLocation location;
  final List<Student> students;
  final Map<StudentId, Appreciation> appreciations;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      for (final Student student in students)
        Padding(
          padding: const EdgeInsets.only(bottom: VxSpacing.small),
          child: StudentsStudentCard(
            location: location,
            student: student,
            appreciation: Option<Appreciation>.fromNullable(appreciations[student.id]),
          ),
        ),
    ],
  );
}
