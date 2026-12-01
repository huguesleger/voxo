import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';

class ExportClassChoice extends StatelessWidget {
  const ExportClassChoice({required this.ready, super.key});

  final ExportReady ready;

  String _progress(SchoolClass schoolClass) {
    final ClassProgress data = ready.data[schoolClass.id] ?? (students: const [], appreciations: const {});
    final List<Student> present = presentStudents(data.students);
    return t.export.written(written: writtenCount(present, data.appreciations), total: present.length);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (BuildContext context, BoxConstraints constraints) => Wrap(
      spacing: VxSpacing.small,
      runSpacing: VxSpacing.small,
      children: <Widget>[
        for (final SchoolClass schoolClass in ready.classes)
          SizedBox(
            width: (constraints.maxWidth - VxSpacing.small) / 2,
            child: VxOptionCard(
              title: schoolClass.name,
              subtitle: Some(_progress(schoolClass)),
              selected: schoolClass.id == ready.selected,
              onSelected: () => context.read<ExportCubit>().select(schoolClass.id),
            ),
          ),
      ],
    ),
  );
}
