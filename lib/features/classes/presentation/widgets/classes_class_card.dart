import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/rules/class_rules.dart';

class ClassesClassCard extends StatelessWidget {
  const ClassesClassCard({required this.schoolClass, super.key});

  final SchoolClass schoolClass;

  @override
  Widget build(BuildContext context) => VxListCard(
    title: schoolClass.name,
    subtitle: schoolClass.subject,
    leading: Some(VxBadgeTile(label: classLevel(schoolClass.name))),
  );
}
