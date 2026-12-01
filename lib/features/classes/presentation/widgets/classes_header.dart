import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/classes/domain/rules/class_progress_rules.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_period_chip.dart';

class ClassesHeader extends StatelessWidget {
  const ClassesHeader({required this.overview, super.key});

  final Option<YearOverview> overview;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Row(
        children: <Widget>[
          Expanded(
            child: Semantics(header: true, child: Text(t.classes.title, style: VxTextStyles.display)),
          ),
          ...overview.match(
            () => const <Widget>[],
            (YearOverview overview) => <Widget>[ClassesPeriodChip(year: overview.year)],
          ),
        ],
      ),
      ...overview.filter((YearOverview overview) => overview.classes.isNotEmpty).match(() => const <Widget>[], (
        YearOverview overview,
      ) {
        final WritingCount count = yearCount(overview);
        return <Widget>[
          const SizedBox(height: VxSpacing.large),
          VxStatFigure(value: count.written, total: count.total, label: Some(t.classes.written)),
          const SizedBox(height: VxSpacing.medium),
          VxProgressBar(value: writingRatio(count), onBlue: true),
        ];
      }),
    ],
  );
}
