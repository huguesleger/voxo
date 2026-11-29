import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';
import 'package:voxo/features/school_years/presentation/bloc/school_year_cubit.dart';

class SchoolYearPeriodKindChoice extends StatelessWidget {
  const SchoolYearPeriodKindChoice({required this.selected, super.key});

  final PeriodKind selected;

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      for (final (int index, PeriodKind kind) in PeriodKind.values.indexed) ...<Widget>[
        if (index > 0) const SizedBox(width: VxSpacing.small),
        Expanded(
          child: VxOptionCard(
            title: switch (kind) {
              PeriodKind.trimester => t.schoolYears.trimesters,
              PeriodKind.semester => t.schoolYears.semesters,
            },
            subtitle: Some(switch (kind) {
              PeriodKind.trimester => t.schoolYears.trimestersDetail,
              PeriodKind.semester => t.schoolYears.semestersDetail,
            }),
            selected: kind == selected,
            onSelected: () => context.read<SchoolYearCubit>().update(periodKind: Some(kind)),
          ),
        ),
      ],
    ],
  );
}
