import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/classes/domain/rules/class_progress_rules.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_class_card.dart';

class ClassesList extends StatelessWidget {
  const ClassesList({required this.overview, super.key});

  final YearOverview overview;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      for (final SchoolClass schoolClass in overview.classes)
        Padding(
          padding: const EdgeInsets.only(bottom: VxSpacing.fieldGap),
          child: ClassesClassCard(
            year: overview.year.id,
            schoolClass: schoolClass,
            count: classCount(progressOf(overview, schoolClass.id)),
          ),
        ),
    ],
  );
}
