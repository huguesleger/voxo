import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/use_cases/watch_year_overview.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/domain/entities/export_file.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/domain/entities/export_sheet.dart';
import 'package:voxo/features/export/domain/export_failure.dart';
import 'package:voxo/features/export/domain/export_repository.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';
import 'package:voxo/features/export/presentation/exported_file.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

import '../../../classes/classes_fixtures.dart';
import '../../../students/students_fixtures.dart';
import '../../export_fixtures.dart';

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

class MockClassesRepository extends Mock implements ClassesRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

class MockAppreciationsRepository extends Mock implements AppreciationsRepository {}

class MockExportRepository extends Mock implements ExportRepository {}

void main() {
  const SchoolYearId year = SchoolYearId('2026-2027');
  final SchoolClass fourthB = schoolClass('4e B');
  final SchoolClass thirdA = schoolClass('3e A');
  final Student ines = student('Inès', 'Benali');
  final Student lea = student('Léa', 'Martin');

  late MockSchoolYearRepository years;
  late MockClassesRepository classes;
  late MockStudentsRepository students;
  late MockAppreciationsRepository appreciations;
  late MockExportRepository export;

  setUpAll(
    () => registerFallbackValue(
      const ExportDocument(fileName: '', format: ExportFormat.xlsx, headers: headers, sheets: <ExportSheet>[]),
    ),
  );

  setUp(() {
    years = MockSchoolYearRepository();
    classes = MockClassesRepository();
    students = MockStudentsRepository();
    appreciations = MockAppreciationsRepository();
    export = MockExportRepository();
    when(
      () => years.watchYears(teacher),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<SchoolYear>>>.value(right(<SchoolYear>[schoolYear()])));
    when(
      () => students.watchStudents(teacher, year, fourthB.id),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Student>>>.value(right(<Student>[ines, lea])));
    when(
      () => students.watchStudents(teacher, year, thirdA.id),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Student>>>.value(right(const <Student>[])));
    when(() => appreciations.watchAppreciations(teacher, year, fourthB.id, Period.t1)).thenAnswer(
      (_) => Stream<Either<AppFailure, List<Appreciation>>>.value(
        right(<Appreciation>[appreciationOf(ines, AppreciationStatus.done, 'Excellent trimestre.')]),
      ),
    );
    when(
      () => appreciations.watchAppreciations(teacher, year, thirdA.id, Period.t1),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Appreciation>>>.value(right(const <Appreciation>[])));
  });

  void givenClasses(List<SchoolClass> list) => when(
    () => classes.watchClasses(teacher, year),
  ).thenAnswer((_) => Stream<Either<AppFailure, List<SchoolClass>>>.value(right(list)));

  ExportCubit build({Option<ClassId> initialClass = const None()}) => ExportCubit(
    teacher: teacher,
    year: const Some(year),
    initialClass: initialClass,
    overview: WatchYearOverview(years: years, classes: classes, students: students, appreciations: appreciations),
    export: export,
    minimalLoading: Duration.zero,
  );

  blocTest<ExportCubit, ExportState>(
    'shows every class with its data, the class of the screen selected',
    setUp: () => givenClasses(<SchoolClass>[fourthB, thirdA]),
    build: () => build(initialClass: Some(fourthB.id)),
    act: (ExportCubit cubit) => cubit.watch(),
    wait: const Duration(milliseconds: 10),
    verify: (ExportCubit cubit) {
      final ExportReady ready = cubit.state as ExportReady;
      expect(ready.classes.map((SchoolClass c) => c.name), <String>['3e A', '4e B']);
      expect(ready.selected, fourthB.id);
      expect(ready.format, ExportFormat.xlsx);
      expect(ready.data[fourthB.id]!.students, <Student>[ines, lea]);
    },
  );

  blocTest<ExportCubit, ExportState>(
    'says there is nothing to export without classes',
    setUp: () => givenClasses(const <SchoolClass>[]),
    build: build,
    act: (ExportCubit cubit) => cubit.watch(),
    wait: const Duration(milliseconds: 10),
    expect: () => <Matcher>[isA<ExportEmpty>()],
  );

  final ExportFile file = ExportFile(fileName: 'f.ods', mimeType: 'application/ods', bytes: Uint8List(1));

  test('builds the selected class in the chosen format and gives the file with its counts', () async {
    givenClasses(<SchoolClass>[fourthB, thirdA]);
    when(() => export.build(any())).thenReturn(TaskEither<AppFailure, ExportFile>.right(file));
    final ExportCubit cubit = build(initialClass: Some(fourthB.id))..watch();
    await Future<void>.delayed(const Duration(milliseconds: 10));
    cubit.chooseFormat(ExportFormat.ods);

    final Option<ExportedFile> exported = await cubit.exportSelected(headers: headers, title: 'Appreciations_4eB_T1');

    final ExportDocument document = verify(() => export.build(captureAny())).captured.single as ExportDocument;
    expect(document.fileName, 'Appreciations_4eB_T1.ods');
    expect(document.format, ExportFormat.ods);
    expect(document.sheets.single.name, '4e B');
    expect(document.sheets.single.rows, <ExportRow>[
      (lastName: 'Benali', firstName: 'Inès', appreciation: 'Excellent trimestre.'),
      (lastName: 'Martin', firstName: 'Léa', appreciation: ''),
    ]);
    final ExportedFile result = exported.toNullable()!;
    expect(
      (result.file, result.className, result.students, result.appreciations, result.format),
      (
        file,
        const Some<String>('4e B'),
        2,
        1,
        ExportFormat.ods,
      ),
    );
    await cubit.close();
  });

  test('builds every class in one workbook and keeps the failure', () async {
    givenClasses(<SchoolClass>[fourthB, thirdA]);
    when(() => export.build(any())).thenReturn(TaskEither<AppFailure, ExportFile>.left(const ExportBuildFailure()));
    final ExportCubit cubit = build()..watch();
    await Future<void>.delayed(const Duration(milliseconds: 10));

    final Option<ExportedFile> exported = await cubit.exportAll(headers: headers, title: 'Appreciations_2026-2027_T1');

    final ExportDocument document = verify(() => export.build(captureAny())).captured.single as ExportDocument;
    expect(document.sheets.map((ExportSheet s) => s.name), <String>['3e A', '4e B']);
    expect(exported, const None());
    expect((cubit.state as ExportReady).failure, const Some<AppFailure>(ExportBuildFailure()));
    await cubit.close();
  });
}
