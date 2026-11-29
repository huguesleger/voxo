import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';

class StudentsHeader extends StatelessWidget {
  const StudentsHeader({required this.loaded, super.key});

  final Option<StudentsLoaded> loaded;

  String _count(int count) => switch (count) {
    0 => t.students.zero,
    1 => t.students.single,
    _ => t.students.several(count: count),
  };

  @override
  Widget build(BuildContext context) => VxTopBar(
    title: loaded.match(() => '', (StudentsLoaded loaded) => loaded.schoolClass.name),
    subtitle: loaded.map((StudentsLoaded loaded) => _count(presentStudents(loaded.students).length)),
    onBack: Some(() => Navigator.of(context).maybePop()),
  );
}
