import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/students/data/data_sources/firestore_students_data_source.dart';
import 'package:voxo/features/students/data/mappers/student_mapper.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

final class StudentsRepositoryImpl implements StudentsRepository {
  const StudentsRepositoryImpl(this._source);

  final FirestoreStudentsDataSource _source;

  ClassPath _path(AccountId teacher, SchoolYearId year, ClassId schoolClass) =>
      (teacherId: teacher.value, yearId: year.value, classId: schoolClass.value);

  @override
  Stream<Either<AppFailure, List<Student>>> watchStudents(AccountId teacher, SchoolYearId year, ClassId schoolClass) =>
      _source
          .watchStudents(_path(teacher, year, schoolClass))
          .map(
            (Either<AppFailure, List<StudentSnapshot>> result) => result.map(
              (List<StudentSnapshot> students) => <Student>[
                for (final StudentSnapshot student in students) firestoreToStudent(student.id, student.data),
              ],
            ),
          );

  @override
  TaskEither<AppFailure, Unit> addStudent(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    StudentDraft draft,
  ) => _source.addStudent(_path(teacher, year, schoolClass), studentDraftToFirestore(draft));

  @override
  TaskEither<AppFailure, Unit> addStudents(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    List<StudentDraft> drafts,
  ) => _source.addStudents(_path(teacher, year, schoolClass), drafts.map(studentDraftToFirestore).toList());

  @override
  TaskEither<AppFailure, Unit> updateStudent(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    StudentId student,
    StudentDraft draft,
  ) => _source.updateStudent(_path(teacher, year, schoolClass), student.value, studentDraftToFirestore(draft));

  @override
  TaskEither<AppFailure, Unit> setArchived(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    StudentId student, {
    required bool archived,
  }) => _source.updateStudent(_path(teacher, year, schoolClass), student.value, <String, Object?>{
    'archived': archived,
  });

  @override
  TaskEither<AppFailure, Unit> deleteStudent(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    StudentId student,
  ) => _source.deleteStudent(_path(teacher, year, schoolClass), student.value);
}
