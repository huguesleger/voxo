import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet_result.dart';
import 'package:voxo/features/students/presentation/widgets/students_accommodation_tags.dart';
import 'package:voxo/features/students/presentation/widgets/students_status_mark.dart';

class StudentsStudentCard extends StatelessWidget {
  const StudentsStudentCard({required this.location, required this.student, required this.appreciation, super.key});

  final ClassLocation location;
  final Student student;
  final Option<Appreciation> appreciation;

  void _open(BuildContext context) => AppreciationPageRoute(
    yearId: location.year.value,
    classId: location.schoolClass.value,
    studentId: student.id.value,
  ).push<void>(context);

  Future<void> _edit(BuildContext context) {
    final StudentsCubit cubit = context.read<StudentsCubit>();
    return VxBottomSheet.show<StudentSheetResult>(context, builder: (_) => StudentSheet(student: Some(student))).then(
      (StudentSheetResult? result) => Option<StudentSheetResult>.fromNullable(result).match(
        () {},
        (StudentSheetResult result) => switch (result) {
          StudentSheetSaved(:final draft) => cubit.updateStudent(student.id, draft),
          StudentSheetArchived() => cubit.archive(student.id),
          StudentSheetRestored() => cubit.restore(student.id),
          StudentSheetDeleted() => VxConfirmSheet.ask(
            context,
            title: t.students.deleteTitle(name: studentFullName(student)),
            message: t.students.deleteMessage,
            confirmLabel: t.students.deleteConfirm,
            cancelLabel: t.students.cancel,
          ).then((bool confirmed) => confirmed ? cubit.deleteStudent(student.id) : null),
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool written = appreciation.match(() => false, (Appreciation a) => a.status == AppreciationStatus.done);
    final List<String> codes = accommodationCodes(student.accommodations);
    return VxListCard(
      title: studentFullName(student),
      titleTrailing: codes.isEmpty ? const None() : Some(StudentsAccommodationTags(codes: codes)),
      subtitle: Some(
        appreciation.match(
          () => t.students.toWrite,
          (Appreciation appreciation) => switch (appreciation.status) {
            AppreciationStatus.draft => t.students.draftTag,
            AppreciationStatus.done =>
              appreciation.text.trim().isEmpty ? t.students.writtenTag : appreciation.text.trim(),
          },
        ),
      ),
      subtitleLeading: Some(
        VxStatusDot(
          tone: appreciation.match(
            () => VxTone.neutral,
            (Appreciation appreciation) => switch (appreciation.status) {
              AppreciationStatus.draft => VxTone.blue,
              AppreciationStatus.done => VxTone.mint,
            },
          ),
        ),
      ),
      leading: Some(
        VxAvatar(
          initials: studentInitials(student),
          tone: student.archived
              ? VxTone.neutral
              : written
              ? VxTone.mint
              : VxTone.blue,
        ),
      ),
      trailing: Some(
        student.archived
            ? VxTag(label: t.students.departedTag, tone: VxTone.neutral)
            : StudentsStatusMark(
                status: appreciation.map((Appreciation a) => a.status),
                dictateLabel: t.students.dictate(name: studentFullName(student)),
                onDictate: () => _open(context),
              ),
      ),
      onTap: Some(() => _open(context)),
      onLongPress: Some(() => _edit(context)),
    );
  }
}
