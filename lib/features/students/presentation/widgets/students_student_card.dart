import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/widgets/students_accommodation_tags.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet_result.dart';

class StudentsStudentCard extends StatelessWidget {
  const StudentsStudentCard({required this.location, required this.student, super.key});

  final ClassLocation location;

  final Student student;

  Future<void> _edit(BuildContext context) {
    final StudentsCubit cubit = context.read<StudentsCubit>();
    return VxBottomSheet.show<StudentSheetResult>(context, builder: (_) => StudentSheet(student: Some(student))).then(
      (StudentSheetResult? result) => Option<StudentSheetResult>.fromNullable(result).match(
        () {},
        (StudentSheetResult result) => switch (result) {
          StudentSheetSaved(:final draft) => cubit.updateStudent(student.id, draft),
          StudentSheetArchived() => cubit.archive(student.id),
          StudentSheetRestored() => cubit.restore(student.id),
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => VxListCard(
    title: studentFullName(student),
    subtitle: Option<String>.of(
      student.accommodations.join(' · '),
    ).filter((String accommodations) => accommodations.isNotEmpty),
    leading: Some(VxAvatar(initials: studentInitials(student), tone: student.archived ? VxTone.neutral : VxTone.mint)),
    trailing: student.archived
        ? Some(VxTag(label: t.students.departedTag, tone: VxTone.neutral))
        : Option<List<String>>.of(
                accommodationCodes(student.accommodations),
              )
              .filter((List<String> codes) => codes.isNotEmpty)
              .map((List<String> codes) => StudentsAccommodationTags(codes: codes)),
    onTap: Some(
      () => AppreciationPageRoute(
        yearId: location.year.value,
        classId: location.schoolClass.value,
        studentId: student.id.value,
      ).push<void>(context),
    ),
    onLongPress: Some(() => _edit(context)),
  );
}
