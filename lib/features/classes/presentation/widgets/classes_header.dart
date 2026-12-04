import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/classes/domain/rules/class_progress_rules.dart';
import 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';
import 'package:voxo/features/classes/presentation/classes_bone_mock.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_period_chip.dart';

class ClassesHeader extends StatelessWidget {
  const ClassesHeader({required this.state, super.key});

  final ClassesState state;

  List<Widget> _summary(YearOverview overview) {
    final WritingCount count = yearCount(overview);
    return <Widget>[
      const SizedBox(height: VxSpacing.large),
      VxStatFigure(value: count.written, total: count.total, label: Some(t.classes.written)),
      const SizedBox(height: VxSpacing.medium),
      VxProgressBar(value: writingRatio(count), onBlue: true),
    ];
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Row(
        children: <Widget>[
          Expanded(
            child: Semantics(header: true, child: Text(t.classes.title, style: VxTextStyles.display)),
          ),
          ...switch (state) {
            ClassesLoading() => <Widget>[
              VxSkeletonizer(onBlue: true, child: ClassesPeriodChip(year: classesBoneMock.year)),
            ],
            ClassesLoaded(:final overview) => <Widget>[ClassesPeriodChip(year: overview.year)],
            ClassesWithoutYear() || ClassesFailed() => const <Widget>[],
          },
        ],
      ),
      ...switch (state) {
        ClassesLoading() => <Widget>[
          VxSkeletonizer(
            onBlue: true,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: _summary(classesBoneMock)),
          ),
        ],
        ClassesLoaded(:final overview) when overview.classes.isNotEmpty => _summary(overview),
        ClassesLoaded() || ClassesWithoutYear() || ClassesFailed() => const <Widget>[],
      },
    ],
  );
}
