import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/presentation/school_year_bone_mock.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/bloc/students_filter.dart';

final List<Student> studentsBoneMock = <Student>[
  for (int index = 0; index < 6; index++)
    Student(id: StudentId('bone-$index'), lastName: t.students.boneName, firstName: '', archived: false),
];

final StudentsLoaded studentsLoadedBoneMock = StudentsLoaded(
  year: schoolYearBoneMock,
  schoolClass: SchoolClass(id: const ClassId('bone'), name: t.classes.boneName, subject: const None()),
  students: studentsBoneMock,
  appreciations: const <StudentId, Appreciation>{},
  query: '',
  filter: StudentsFilter.all,
  writeFailure: const None(),
);
