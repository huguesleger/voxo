import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';

abstract interface class StudentsRepository {
  Stream<Either<AppFailure, List<Student>>> watchStudents(AccountId teacher, SchoolYearId year, ClassId schoolClass);
  TaskEither<AppFailure, Unit> addStudent(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    StudentDraft draft,
  );
  TaskEither<AppFailure, Unit> addStudents(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    List<StudentDraft> drafts,
  );
  TaskEither<AppFailure, Unit> updateStudent(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    StudentId student,
    StudentDraft draft,
  );
  TaskEither<AppFailure, Unit> setArchived(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    StudentId student, {
    required bool archived,
  });
  TaskEither<AppFailure, Unit> deleteStudent(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    StudentId student,
  );
}
