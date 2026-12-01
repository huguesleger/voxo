import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/class_status.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/rules/class_progress_rules.dart';
import 'package:voxo/features/classes/domain/rules/class_rules.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_import_link.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

class ClassesClassCard extends StatelessWidget {
  const ClassesClassCard({required this.year, required this.schoolClass, required this.count, super.key});

  final SchoolYearId year;
  final SchoolClass schoolClass;
  final WritingCount count;

  @override
  Widget build(BuildContext context) {
    final ClassStatus status = classStatus(count);
    return VxListCard(
      title: schoolClass.name,
      subtitle: Some(switch (status) {
        ClassStatus.empty => t.classes.noStudents,
        ClassStatus.notStarted ||
        ClassStatus.inProgress ||
        ClassStatus.done => t.classes.count(written: count.written, total: count.total),
      }),
      subtitleTrailing: switch (status) {
        ClassStatus.empty => Some(ClassesImportLink(year: year, schoolClass: schoolClass.id)),
        ClassStatus.notStarted || ClassStatus.inProgress || ClassStatus.done => const None(),
      },
      leading: Some(VxBadgeTile(label: classLevel(schoolClass.name))),
      titleEnd: Some(switch (status) {
        ClassStatus.done => VxTag(label: t.classes.statusDone, tone: VxTone.mint),
        ClassStatus.inProgress => VxTag(label: t.classes.statusInProgress, tone: VxTone.blue),
        ClassStatus.notStarted => VxTag(label: t.classes.statusNotStarted, tone: VxTone.neutral),
        ClassStatus.empty => VxTag(label: t.classes.statusEmpty, tone: VxTone.neutral),
      }),
      bottom: Some(
        VxProgressBar(
          value: writingRatio(count),
          tone: switch (status) {
            ClassStatus.done => VxTone.mint,
            ClassStatus.inProgress || ClassStatus.notStarted || ClassStatus.empty => VxTone.blue,
          },
        ),
      ),
      onTap: Some(() => StudentsPageRoute(yearId: year.value, classId: schoolClass.id.value).push<void>(context)),
    );
  }
}
