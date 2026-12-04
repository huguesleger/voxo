import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
import 'package:voxo/features/students/domain/students_repository.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';

import '../../../classes/classes_fixtures.dart';
import '../../students_fixtures.dart';

class MockClassesRepository extends Mock implements ClassesRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

class MockAppreciationsRepository extends Mock implements AppreciationsRepository {}

void main() {
  const SchoolYearId year = SchoolYearId('2026-2027');
  const ClassId classId = ClassId('4e B');
  late MockClassesRepository classes;
  late MockStudentsRepository students;
  late MockSchoolYearRepository years;
  late MockAppreciationsRepository appreciations;
  late StreamController<Either<AppFailure, Option<SchoolClass>>> classStream;
  late StreamController<Either<AppFailure, List<Student>>> studentStream;

  setUpAll(() {
    registerFallbackValue(const AccountId('x'));
    registerFallbackValue(const SchoolYearId('x'));
    registerFallbackValue(const ClassId('x'));
    registerFallbackValue(const StudentId('x'));
    registerFallbackValue(const StudentDraft(lastName: 'x', firstName: 'x'));
  });

  setUp(() {
    classes = MockClassesRepository();
    students = MockStudentsRepository();
    years = MockSchoolYearRepository();
    appreciations = MockAppreciationsRepository();
    classStream = StreamController<Either<AppFailure, Option<SchoolClass>>>.broadcast();
    studentStream = StreamController<Either<AppFailure, List<Student>>>.broadcast();
    when(() => classes.watchClass(teacher, year, classId)).thenAnswer((_) => classStream.stream);
    when(() => students.watchStudents(teacher, year, classId)).thenAnswer((_) => studentStream.stream);
    when(
      () => years.watchYears(teacher),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<SchoolYear>>>.value(right(<SchoolYear>[schoolYear()])));
    when(
      () => appreciations.watchAppreciations(teacher, year, classId, Period.t1),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Appreciation>>>.value(right(const <Appreciation>[])));
  });

  tearDown(() async {
    await classStream.close();
    await studentStream.close();
  });

  StudentsCubit build() => StudentsCubit(
    teacher: teacher,
    year: year,
    schoolClass: classId,
    years: years,
    classes: classes,
    students: students,
    appreciations: appreciations,
    minimalLoading: Duration.zero,
  );

  Future<void> load(StudentsCubit cubit) async {
    cubit.watch();
    await pumpEventQueue();
    classStream.add(right(Some(schoolClass('4e B'))));
    studentStream.add(right(<Student>[student('Léa', 'Martin')]));
    await pumpEventQueue();
  }

  blocTest<StudentsCubit, StudentsState>(
    'shows the class with its students and keeps the search',
    build: build,
    act: (StudentsCubit cubit) async {
      await load(cubit);
      cubit.search('lea');
      studentStream.add(right(<Student>[student('Léa', 'Martin'), student('Hugo', 'Moreau')]));
    },
    expect: () => <Matcher>[
      isA<StudentsLoading>(),
      isA<StudentsLoaded>().having((StudentsLoaded s) => s.schoolClass.name, 'class', '4e B'),
      isA<StudentsLoaded>().having((StudentsLoaded s) => s.query, 'query', 'lea'),
      isA<StudentsLoaded>()
          .having((StudentsLoaded s) => s.students.length, 'students', 2)
          .having((StudentsLoaded s) => s.query, 'query', 'lea'),
    ],
  );

  blocTest<StudentsCubit, StudentsState>(
    'says the class is missing',
    build: build,
    act: (StudentsCubit cubit) async {
      cubit.watch();
      await pumpEventQueue();
      classStream.add(right(const None()));
      studentStream.add(right(const <Student>[]));
    },
    expect: () => <Matcher>[isA<StudentsLoading>(), isA<StudentsMissing>()],
  );

  blocTest<StudentsCubit, StudentsState>(
    'adds, renames, archives and restores students',
    setUp: () {
      when(() => students.addStudent(any(), any(), any(), any())).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
      when(
        () => students.updateStudent(any(), any(), any(), any(), any()),
      ).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
      when(
        () => students.setArchived(any(), any(), any(), any(), archived: any(named: 'archived')),
      ).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    },
    build: build,
    act: (StudentsCubit cubit) async {
      await load(cubit);
      await cubit.addStudent(const StudentDraft(lastName: 'Moreau', firstName: 'Hugo'));
      await cubit.updateStudent(const StudentId('lea'), const StudentDraft(lastName: 'Martin', firstName: 'Léa'));
      await cubit.archive(const StudentId('lea'));
      await cubit.restore(const StudentId('lea'));
    },
    verify: (_) {
      verify(() => students.addStudent(teacher, year, classId, any())).called(1);
      verify(() => students.updateStudent(teacher, year, classId, const StudentId('lea'), any())).called(1);
      verify(() => students.setArchived(teacher, year, classId, const StudentId('lea'), archived: true)).called(1);
      verify(() => students.setArchived(teacher, year, classId, const StudentId('lea'), archived: false)).called(1);
    },
  );

  blocTest<StudentsCubit, StudentsState>(
    'shows a write failure without leaving the list',
    setUp: () => when(
      () => students.addStudent(any(), any(), any(), any()),
    ).thenReturn(TaskEither<AppFailure, Unit>.left(const UnknownFailure())),
    build: build,
    act: (StudentsCubit cubit) async {
      await load(cubit);
      await cubit.addStudent(const StudentDraft(lastName: 'Moreau', firstName: 'Hugo'));
    },
    skip: 2,
    expect: () => <Matcher>[
      isA<StudentsLoaded>().having((StudentsLoaded s) => s.writeFailure.isSome(), 'failure', isTrue),
    ],
  );

  blocTest<StudentsCubit, StudentsState>(
    'deletes a student',
    setUp: () => when(
      () => students.deleteStudent(any(), any(), any(), any()),
    ).thenReturn(TaskEither<AppFailure, Unit>.right(unit)),
    build: build,
    act: (StudentsCubit cubit) async {
      await load(cubit);
      await cubit.deleteStudent(const StudentId('lea'));
    },
    verify: (_) => verify(() => students.deleteStudent(teacher, year, classId, const StudentId('lea'))).called(1),
  );

  blocTest<StudentsCubit, StudentsState>(
    'deletes the class without showing it as missing',
    setUp: () => when(
      () => classes.deleteClass(any(), any(), any()),
    ).thenReturn(TaskEither<AppFailure, Unit>.right(unit)),
    build: build,
    act: (StudentsCubit cubit) async {
      await load(cubit);
      await cubit.deleteClass();
      classStream.add(right(const None()));
      await pumpEventQueue();
    },
    skip: 2,
    expect: () => <Matcher>[isA<StudentsDeletingClass>(), isA<StudentsClassDeleted>()],
    verify: (_) => verify(() => classes.deleteClass(teacher, year, classId)).called(1),
  );

  blocTest<StudentsCubit, StudentsState>(
    'keeps the class on screen with the failure when the deletion fails',
    setUp: () => when(
      () => classes.deleteClass(any(), any(), any()),
    ).thenReturn(TaskEither<AppFailure, Unit>.left(const UnknownFailure())),
    build: build,
    act: (StudentsCubit cubit) async {
      await load(cubit);
      await cubit.deleteClass();
    },
    skip: 2,
    expect: () => <Matcher>[
      isA<StudentsDeletingClass>(),
      isA<StudentsLoaded>().having((StudentsLoaded s) => s.writeFailure.isSome(), 'failure', isTrue),
    ],
  );
}
