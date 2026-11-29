import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_table.dart';
import 'package:voxo/features/roster_import/domain/roster_failure.dart';
import 'package:voxo/features/roster_import/domain/roster_repository.dart';
import 'package:voxo/features/roster_import/presentation/bloc/roster_import_cubit.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

import '../../../classes/classes_fixtures.dart';
import '../../../students/students_fixtures.dart';

class MockRosterRepository extends Mock implements RosterRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

void main() {
  const SchoolYearId year = SchoolYearId('2026-2027');
  const ClassId classId = ClassId('5e A');
  late MockRosterRepository roster;
  late MockStudentsRepository students;

  setUpAll(() {
    registerFallbackValue(const AccountId('x'));
    registerFallbackValue(const SchoolYearId('x'));
    registerFallbackValue(const ClassId('x'));
    registerFallbackValue(<StudentDraft>[]);
  });

  setUp(() {
    roster = MockRosterRepository();
    students = MockStudentsRepository();
    when(
      () => students.watchStudents(teacher, year, classId),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Student>>>.value(right(<Student>[student('Léa', 'MARTIN')])));
    when(() => students.addStudents(any(), any(), any(), any())).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
  });

  RosterImportCubit build() => RosterImportCubit(
    teacher: teacher,
    year: year,
    schoolClass: classId,
    roster: roster,
    students: students,
    minimalLoading: Duration.zero,
  )..watchExisting();

  RosterTable pronoteTable() => const RosterTable(<List<String>>[
    <String>['Élèves', 'Sexe', ''],
    <String>['MARTIN Léa', 'Féminin', 'PAP'],
    <String>['MOREAU Hugo', 'Masculin', 'PPS avec AESH, PPS'],
  ]);

  blocTest<RosterImportCubit, RosterImportState>(
    'imports a Pronote file without the students already in the class',
    setUp: () => when(
      () => roster.pickRoster(),
    ).thenReturn(TaskEither<AppFailure, Option<RosterTable>>.right(Some(pronoteTable()))),
    build: build,
    act: (RosterImportCubit cubit) async {
      await pumpEventQueue();
      await cubit.pickFile();
      await cubit.confirm();
    },
    expect: () => <Matcher>[isA<RosterReading>(), isA<RosterPreview>(), isA<RosterSaving>(), isA<RosterImported>()],
    verify: (_) {
      final List<StudentDraft> drafts =
          verify(() => students.addStudents(teacher, year, classId, captureAny())).captured.single
              as List<StudentDraft>;
      expect(drafts.map((StudentDraft d) => '${d.lastName} ${d.accommodations.join()}'), <String>[
        'MOREAU PPS avec AESH',
      ]);
    },
  );

  blocTest<RosterImportCubit, RosterImportState>(
    'comes back to the choice when the picker is cancelled or the file is not a Pronote list',
    setUp: () {
      var calls = 0;
      when(() => roster.pickRoster()).thenAnswer(
        (_) => calls++ == 0
            ? TaskEither<AppFailure, Option<RosterTable>>.right(const None())
            : TaskEither<AppFailure, Option<RosterTable>>.right(
                const Some(
                  RosterTable(<List<String>>[
                    <String>['Classe', 'Matière'],
                    <String>['5e A', 'Français'],
                  ]),
                ),
              ),
      );
    },
    build: build,
    act: (RosterImportCubit cubit) async {
      await cubit.pickFile();
      await cubit.pickFile();
    },
    expect: () => <Matcher>[
      isA<RosterReading>(),
      isA<RosterChoosing>().having((RosterChoosing s) => s.failure, 'failure', const None()),
      isA<RosterReading>(),
      isA<RosterChoosing>().having((RosterChoosing s) => s.failure, 'failure', const Some(RosterNameColumnMissing())),
    ],
  );
}
