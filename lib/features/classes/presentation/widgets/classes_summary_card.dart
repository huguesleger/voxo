import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/classes/domain/rules/class_progress_rules.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_resume_panel.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';

class ClassesSummaryCard extends StatelessWidget {
  const ClassesSummaryCard({required this.overview, super.key});

  final YearOverview overview;

  @override
  Widget build(BuildContext context) {
    final WritingCount count = yearCount(overview);
    return VxHighlightCard(
      child: Padding(
        padding: const EdgeInsets.all(VxSpacing.extraSmall),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              switch (overview.year.periodKind) {
                PeriodKind.trimester => t.classes.summaryTrimester,
                PeriodKind.semester => t.classes.summarySemester,
              },
              style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
            ),
            const SizedBox(height: VxSpacing.small),
            VxStatFigure(value: count.written, total: count.total),
            const SizedBox(height: VxSpacing.medium),
            VxProgressBar(value: writingRatio(count), onBlue: true),
            ...resumePoint(overview).match(
              () => const <Widget>[],
              (ResumePoint point) => <Widget>[
                const SizedBox(height: VxSpacing.medium),
                ClassesResumePanel(year: overview.year.id, point: point),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
