import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';

class StudentsNextAction extends StatelessWidget {
  const StudentsNextAction({required this.loaded, required this.location, super.key});

  final StudentsLoaded loaded;
  final ClassLocation location;

  void _open(BuildContext context, Student student) => AppreciationPageRoute(
    yearId: location.year.value,
    classId: location.schoolClass.value,
    studentId: student.id.value,
  ).push<void>(context);

  @override
  Widget build(BuildContext context) {
    final List<Student> present = presentStudents(loaded.students);
    return Option<Student>.fromNullable(present.firstOrNull).match(
      () => const SizedBox.shrink(),
      (Student first) => nextToWrite(present, loaded.appreciations).match(
        () => VxActionBar(
          title: t.students.reviewClass,
          subtitle: Some(t.students.allWritten),
          icon: VxIcons.forward,
          onPressed: () => _open(context, first),
        ),
        (Student next) => VxActionBar(
          title: t.students.dictateNext,
          subtitle: Some(t.students.nextStudent(name: studentFullName(next))),
          icon: VxIcons.microphone,
          onPressed: () => _open(context, next),
        ),
      ),
    );
  }
}
