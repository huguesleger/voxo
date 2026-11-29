import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/rules/class_rules.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

class ClassesClassCard extends StatelessWidget {
  const ClassesClassCard({required this.year, required this.schoolClass, super.key});

  final SchoolYearId year;
  final SchoolClass schoolClass;

  @override
  Widget build(BuildContext context) => VxListCard(
    title: schoolClass.name,
    subtitle: schoolClass.subject,
    leading: Some(VxBadgeTile(label: classLevel(schoolClass.name))),
    onTap: Some(() => StudentsPageRoute(yearId: year.value, classId: schoolClass.id.value).push<void>(context)),
  );
}
