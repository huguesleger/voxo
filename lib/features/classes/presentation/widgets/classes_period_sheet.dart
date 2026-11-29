import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/rules/school_year_rules.dart';
import 'package:voxo/features/school_years/presentation/period_label.dart';

class ClassesPeriodSheet extends StatelessWidget {
  const ClassesPeriodSheet({required this.year, super.key});

  final SchoolYear year;

  @override
  Widget build(BuildContext context) => VxBottomSheet(
    title: t.schoolYears.choosePeriod,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final Period period in periodsOf(year.periodKind))
          Padding(
            padding: const EdgeInsets.only(bottom: VxSpacing.small),
            child: VxOptionCard(
              title: periodLabel(period),
              selected: period == year.activePeriod,
              onSelected: () => Navigator.of(context).pop(period),
            ),
          ),
      ],
    ),
  );
}
