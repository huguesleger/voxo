import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/presentation/school_year_bone_mock.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/presentation/students_bone_mock.dart';

final AppreciationEditing appreciationBoneMock = AppreciationEditing(
  year: schoolYearBoneMock,
  schoolClass: SchoolClass(id: const ClassId('bone'), name: t.classes.boneName, subject: const None()),
  students: studentsBoneMock,
  saved: const <StudentId, Appreciation>{},
  current: studentsBoneMock.first,
  text: '',
  writeFailure: const None(),
);
