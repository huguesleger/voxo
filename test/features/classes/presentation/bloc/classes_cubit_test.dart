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
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/classes/domain/use_cases/watch_year_overview.dart';
import 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

import '../../../students/students_fixtures.dart';
import '../../classes_fixtures.dart';

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

class MockClassesRepository extends Mock implements ClassesRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

class MockAppreciationsRepository extends Mock implements AppreciationsRepository {}

void main() {
  late MockSchoolYearRepository years;
  late MockClassesRepository classes;
  late MockStudentsRepository students;
  late MockAppreciationsRepository appreciations;
  late StreamController<Either<AppFailure, List<SchoolYear>>> yearStream;
  late StreamController<Either<AppFailure, List<SchoolClass>>> classStream;

  setUpAll(() {
    registerFallbackValue(const SchoolYearId('x'));
    registerFallbackValue(const AccountId('x'));
    registerFallbackValue(Period.t1);
    registerFallbackValue(const ClassId('x'));
    registerFallbackValue(const SchoolClassDraft(name: 'x', subject: None()));
  });

  setUp(() {
    years = MockSchoolYearRepository();
    classes = MockClassesRepository();
    students = MockStudentsRepository();
    appreciations = MockAppreciationsRepository();
    when(
      () => students.watchStudents(teacher, any(), any()),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Student>>>.value(right(<Student>[student('Léa', 'Martin')])));
    when(
      () => appreciations.watchAppreciations(teacher, any(), any(), any()),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Appreciation>>>.value(right(const <Appreciation>[])));
    yearStream = StreamController<Either<AppFailure, List<SchoolYear>>>();
    classStream = StreamController<Either<AppFailure, List<SchoolClass>>>.broadcast();
    when(() => years.watchYears(teacher)).thenAnswer((_) => yearStream.stream);
    when(() => classes.watchClasses(teacher, any())).thenAnswer((_) => classStream.stream);
  });

  tearDown(() async {
    await yearStream.close();
    await classStream.close();
  });

  ClassesCubit build() => ClassesCubit(
    teacher: teacher,
    overview: WatchYearOverview(years: years, classes: classes, students: students, appreciations: appreciations),
    years: years,
    classes: classes,
    minimalLoading: Duration.zero,
  );

  blocTest<ClassesCubit, ClassesState>(
    'asks to prepare the year when none exists',
    build: build,
    act: (ClassesCubit cubit) async {
      cubit.watch();
      await pumpEventQueue();
      yearStream.add(right(const <SchoolYear>[]));
    },
    expect: () => <Matcher>[isA<ClassesLoading>(), isA<ClassesWithoutYear>()],
  );

  blocTest<ClassesCubit, ClassesState>(
    'lists the classes of the current year sorted by name',
    build: build,
    act: (ClassesCubit cubit) async {
      cubit.watch();
      await pumpEventQueue();
      yearStream.add(right(<SchoolYear>[schoolYear()]));
      await pumpEventQueue();
      classStream.add(right(<SchoolClass>[schoolClass('6e A'), schoolClass('3e A')]));
    },
    expect: () => <Matcher>[
      isA<ClassesLoading>(),
      isA<ClassesLoaded>().having(
        (ClassesLoaded state) => state.classes.map((SchoolClass c) => c.name).toList(),
        'names',
        <String>['3e A', '6e A'],
      ),
    ],
  );

  blocTest<ClassesCubit, ClassesState>(
    'follows the appreciations of the new period when it changes',
    build: build,
    act: (ClassesCubit cubit) async {
      cubit.watch();
      await pumpEventQueue();
      yearStream.add(right(<SchoolYear>[schoolYear()]));
      await pumpEventQueue();
      classStream.add(right(<SchoolClass>[schoolClass('4e B')]));
      await pumpEventQueue();
      yearStream.add(right(<SchoolYear>[schoolYear(activePeriod: Period.t2)]));
      await pumpEventQueue();
      classStream.add(right(<SchoolClass>[schoolClass('4e B')]));
    },
    expect: () => <Matcher>[
      isA<ClassesLoading>(),
      isA<ClassesLoaded>().having((ClassesLoaded state) => state.year.activePeriod, 'period', Period.t1),
      isA<ClassesLoaded>()
          .having((ClassesLoaded state) => state.year.activePeriod, 'period', Period.t2)
          .having((ClassesLoaded state) => state.classes.length, 'classes', 1),
    ],
    verify: (_) =>
        verify(() => appreciations.watchAppreciations(teacher, any(), const ClassId('4e B'), Period.t2)).called(1),
  );

  blocTest<ClassesCubit, ClassesState>(
    'shows the failure of the year stream',
    build: build,
    act: (ClassesCubit cubit) async {
      cubit.watch();
      await pumpEventQueue();
      yearStream.add(left(const UnknownFailure()));
    },
    expect: () => <Matcher>[isA<ClassesLoading>(), isA<ClassesFailed>()],
  );

  blocTest<ClassesCubit, ClassesState>(
    'creates a class in the current year and changes the period',
    setUp: () {
      when(() => classes.createClass(any(), any(), any())).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
      when(() => years.setActivePeriod(any(), any(), any())).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    },
    build: build,
    act: (ClassesCubit cubit) async {
      cubit.watch();
      await pumpEventQueue();
      yearStream.add(right(<SchoolYear>[schoolYear()]));
      await pumpEventQueue();
      classStream.add(right(<SchoolClass>[]));
      await pumpEventQueue();
      await cubit.createClass(const SchoolClassDraft(name: '4e B', subject: None()));
      await cubit.selectPeriod(Period.t1);
      await cubit.selectPeriod(Period.t2);
    },
    verify: (_) {
      verify(() => classes.createClass(teacher, const SchoolYearId('2026-2027'), any())).called(1);
      verify(() => years.setActivePeriod(teacher, const SchoolYearId('2026-2027'), Period.t2)).called(1);
    },
  );
}
