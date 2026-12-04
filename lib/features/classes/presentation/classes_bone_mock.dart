import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/classes/domain/rules/class_progress_rules.dart';
import 'package:voxo/features/school_years/presentation/school_year_bone_mock.dart';
import 'package:voxo/features/students/presentation/students_bone_mock.dart';

final YearOverview classesBoneMock = YearOverview(
  year: schoolYearBoneMock,
  classes: <SchoolClass>[
    for (int index = 0; index < 4; index++)
      SchoolClass(id: ClassId('bone-$index'), name: t.classes.boneName, subject: Some(t.classes.subjectHint)),
  ],
  progress: const <ClassId, ClassProgress>{},
);

final ResumePoint classesResumeBoneMock = (
  schoolClass: classesBoneMock.classes.first,
  student: studentsBoneMock.first,
);
