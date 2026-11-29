import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';

import '../../classes_fixtures.dart';

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

class MockClassesRepository extends Mock implements ClassesRepository {}

void main() {
  late MockSchoolYearRepository years;
  late MockClassesRepository classes;
  late StreamController<Either<AppFailure, List<SchoolYear>>> yearStream;
  late StreamController<Either<AppFailure, List<SchoolClass>>> classStream;

  setUpAll(() {
    registerFallbackValue(const SchoolYearId('x'));
    registerFallbackValue(const AccountId('x'));
    registerFallbackValue(Period.t1);
    registerFallbackValue(const SchoolClassDraft(name: 'x', subject: None()));
  });

  setUp(() {
    years = MockSchoolYearRepository();
    classes = MockClassesRepository();
    yearStream = StreamController<Either<AppFailure, List<SchoolYear>>>();
    classStream = StreamController<Either<AppFailure, List<SchoolClass>>>.broadcast();
    when(() => years.watchYears(teacher)).thenAnswer((_) => yearStream.stream);
    when(() => classes.watchClasses(teacher, any())).thenAnswer((_) => classStream.stream);
  });

  tearDown(() async {
    await yearStream.close();
    await classStream.close();
  });

  ClassesCubit build() => ClassesCubit(teacher: teacher, years: years, classes: classes, minimalLoading: Duration.zero);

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
    'follows a period change without reloading the classes',
    build: build,
    act: (ClassesCubit cubit) async {
      cubit.watch();
      await pumpEventQueue();
      yearStream.add(right(<SchoolYear>[schoolYear()]));
      await pumpEventQueue();
      classStream.add(right(<SchoolClass>[schoolClass('4e B')]));
      await pumpEventQueue();
      yearStream.add(right(<SchoolYear>[schoolYear(activePeriod: Period.t2)]));
    },
    expect: () => <Matcher>[
      isA<ClassesLoading>(),
      isA<ClassesLoaded>(),
      isA<ClassesLoaded>()
          .having((ClassesLoaded state) => state.year.activePeriod, 'period', Period.t2)
          .having((ClassesLoaded state) => state.classes.length, 'classes', 1),
    ],
    verify: (_) => verify(() => classes.watchClasses(teacher, any())).called(1),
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
