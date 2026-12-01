import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_period_sheet.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/presentation/period_label.dart';

class ClassesPeriodChip extends StatelessWidget {
  const ClassesPeriodChip({required this.year, super.key});

  final SchoolYear year;

  Future<void> _choose(BuildContext context) {
    final ClassesCubit cubit = context.read<ClassesCubit>();
    return VxBottomSheet.show<Period>(
      context,
      builder: (_) => ClassesPeriodSheet(year: year),
    ).then((Period? period) => Option<Period>.fromNullable(period).match(() {}, cubit.selectPeriod));
  }

  @override
  Widget build(BuildContext context) =>
      VxSelectChip(label: periodLabel(year.activePeriod), onPressed: () => _choose(context), onBlue: true);
}
