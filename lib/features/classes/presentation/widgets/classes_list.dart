import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_class_card.dart';

class ClassesList extends StatelessWidget {
  const ClassesList({required this.classes, super.key});

  final List<SchoolClass> classes;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      for (final SchoolClass schoolClass in classes)
        Padding(
          padding: const EdgeInsets.only(bottom: VxSpacing.small),
          child: ClassesClassCard(schoolClass: schoolClass),
        ),
    ],
  );
}
