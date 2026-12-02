import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/school_years/presentation/period_label.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';

class AppreciationStudentHeader extends StatelessWidget {
  const AppreciationStudentHeader({required this.editing, super.key});

  final AppreciationEditing editing;

  @override
  Widget build(BuildContext context) {
    final Option<AppreciationStatus> status = Option<Appreciation>.fromNullable(
      editing.saved[editing.current.id],
    ).map((Appreciation appreciation) => appreciation.status);
    return Row(
      children: <Widget>[
        VxAvatar(initials: studentInitials(editing.current), size: VxSpacing.avatarLarge, onBlue: true),
        const SizedBox(width: VxSpacing.fieldGap),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Semantics(
                header: true,
                child: Text(
                  studentFullName(editing.current),
                  style: VxTextStyles.title.copyWith(color: VxColors.onBlue),
                ),
              ),
              const SizedBox(height: VxSpacing.extraSmall),
              Wrap(
                spacing: VxSpacing.small,
                runSpacing: VxSpacing.extraSmall,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  Text(
                    t.appreciations.caption(
                      schoolClass: editing.schoolClass.name,
                      period: periodLabel(editing.year.activePeriod),
                    ),
                    style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
                  ),
                  for (final String code in accommodationCodes(editing.current.accommodations))
                    VxTag(label: code, tone: VxTone.blue, onBlue: true),
                  ...status.match(
                    () => const <Widget>[],
                    (AppreciationStatus status) => <Widget>[
                      switch (status) {
                        AppreciationStatus.done => VxTag(label: t.appreciations.statusDone, tone: VxTone.mint),
                        AppreciationStatus.draft => VxTag(label: t.appreciations.statusDraft, tone: VxTone.blue),
                      },
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
