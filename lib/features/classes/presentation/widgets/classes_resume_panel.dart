import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/rules/class_progress_rules.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';

class ClassesResumePanel extends StatelessWidget {
  const ClassesResumePanel({required this.year, required this.point, super.key});

  final SchoolYearId year;
  final ResumePoint point;

  void _resume(BuildContext context) => AppreciationPageRoute(
    yearId: year.value,
    classId: point.schoolClass.id.value,
    studentId: point.student.id.value,
  ).push<void>(context);

  @override
  Widget build(BuildContext context) => Material(
    color: VxColors.blueSurface,
    shape: const RoundedRectangleBorder(borderRadius: VxRadius.card),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () => _resume(context),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(VxSpacing.medium, VxSpacing.fieldGap, VxSpacing.small, VxSpacing.fieldGap),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(t.classes.resume, style: VxTextStyles.detail.copyWith(color: VxColors.onBlueMuted)),
                  const SizedBox(height: 2),
                  Text(
                    t.classes.resumeTarget(
                      className: point.schoolClass.name,
                      student: studentFullName(point.student),
                    ),
                    style: VxTextStyles.itemTitle.copyWith(color: VxColors.onBlue),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: VxSpacing.small),
            VxRoundIconButton(
              icon: VxIcons.microphone,
              style: VxRoundIconStyle.mint,
              size: VxSpacing.controlButton,
              tooltip: Some(t.classes.resumeAction),
              onPressed: () => _resume(context),
            ),
          ],
        ),
      ),
    ),
  );
}
