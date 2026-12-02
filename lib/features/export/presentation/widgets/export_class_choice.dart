import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/rules/class_progress_rules.dart';
import 'package:voxo/features/export/domain/rules/export_rules.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';
import 'package:voxo/features/export/presentation/widgets/export_class_option.dart';

class ExportClassChoice extends StatelessWidget {
  const ExportClassChoice({required this.ready, super.key});

  final ExportReady ready;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      for (final SchoolClass schoolClass in exportClassOrder(ready.classes, ready.data))
        Padding(
          padding: const EdgeInsets.only(bottom: VxSpacing.fieldGap),
          child: ExportClassOption(
            schoolClass: schoolClass,
            progress: ready.data[schoolClass.id] ?? emptyProgress,
            selected: schoolClass.id == ready.selected,
          ),
        ),
    ],
  );
}
