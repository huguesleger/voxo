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

class ExportClassOption extends StatelessWidget {
  const ExportClassOption({required this.schoolClass, required this.progress, required this.selected, super.key});

  final SchoolClass schoolClass;
  final ClassProgress progress;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final List<Student> present = presentStudents(progress.students);
    final int written = writtenCount(present, progress.appreciations);
    return Opacity(
      opacity: present.isEmpty ? 0.5 : 1,
      child: VxListCard(
        title: schoolClass.name,
        selected: selected,
        leading: Some(VxRadioDot(selected: selected)),
        titleEnd: Some(
          Text(
            present.isEmpty ? t.export.noStudents : t.export.written(written: written, total: present.length),
            style: VxTextStyles.detail,
          ),
        ),
        bottom: Some(VxProgressBar(value: present.isEmpty ? 0 : written / present.length)),
        onTap: present.isEmpty ? const None() : Some(() => context.read<ExportCubit>().select(schoolClass.id)),
      ),
    );
  }
}
