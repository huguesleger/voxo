import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';
import 'package:voxo/features/school_years/presentation/school_year_bone_mock.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/presentation/students_bone_mock.dart';

final List<SchoolClass> _boneClasses = <SchoolClass>[
  for (int index = 0; index < 3; index++)
    SchoolClass(id: ClassId('bone-$index'), name: t.classes.boneName, subject: const None()),
];

final ExportReady exportBoneMock = ExportReady(
  year: schoolYearBoneMock,
  classes: _boneClasses,
  data: <ClassId, ClassProgress>{
    for (final SchoolClass schoolClass in _boneClasses)
      schoolClass.id: (
        students: studentsBoneMock.take(4).toList(),
        appreciations: const <StudentId, Appreciation>{},
      ),
  },
  selected: _boneClasses.first.id,
  format: ExportFormat.xlsx,
  failure: const None(),
);
