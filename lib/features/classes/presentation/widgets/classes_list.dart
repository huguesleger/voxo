import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_class_card.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

class ClassesList extends StatelessWidget {
  const ClassesList({required this.year, required this.classes, super.key});

  final SchoolYearId year;
  final List<SchoolClass> classes;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      for (final SchoolClass schoolClass in classes)
        Padding(
          padding: const EdgeInsets.only(bottom: VxSpacing.small),
          child: ClassesClassCard(year: year, schoolClass: schoolClass),
        ),
    ],
  );
}
