import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/appreciations/presentation/bloc/validation_result.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

import '../../../classes/classes_fixtures.dart';
import '../../../students/students_fixtures.dart';

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

class MockClassesRepository extends Mock implements ClassesRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

class MockAppreciationsRepository extends Mock implements AppreciationsRepository {}

void main() {
  const SchoolYearId year = SchoolYearId('2026-2027');
  const ClassId classId = ClassId('4e B');
  final Student ines = student('Inès', 'Benali');
  final Student lea = student('Léa', 'Martin');
  late MockAppreciationsRepository appreciations;
  late AppreciationCubit cubit;

  setUpAll(() {
    registerFallbackValue(const AccountId('x'));
    registerFallbackValue(const SchoolYearId('x'));
    registerFallbackValue(const ClassId('x'));
    registerFallbackValue(Period.t1);
    registerFallbackValue(
      const Appreciation(student: StudentId('x'), period: Period.t1, text: '', status: AppreciationStatus.draft),
    );
  });

  setUp(() async {
    final MockSchoolYearRepository years = MockSchoolYearRepository();
    final MockClassesRepository classes = MockClassesRepository();
    final MockStudentsRepository students = MockStudentsRepository();
    appreciations = MockAppreciationsRepository();
    when(
      () => years.watchYears(teacher),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<SchoolYear>>>.value(right(<SchoolYear>[schoolYear()])));
    when(
      () => classes.watchClass(teacher, year, classId),
    ).thenAnswer((_) => Stream<Either<AppFailure, Option<SchoolClass>>>.value(right(Some(schoolClass('4e B')))));
    when(
      () => students.watchStudents(teacher, year, classId),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Student>>>.value(right(<Student>[lea, ines])));
    when(() => appreciations.watchAppreciations(teacher, year, classId, Period.t1)).thenAnswer(
      (_) => Stream<Either<AppFailure, List<Appreciation>>>.value(
        right(<Appreciation>[
          Appreciation(student: lea.id, period: Period.t1, text: 'Bon trimestre.', status: AppreciationStatus.draft),
        ]),
      ),
    );
    when(
      () => appreciations.saveAppreciation(any(), any(), any(), any()),
    ).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    cubit = AppreciationCubit(
      teacher: teacher,
      year: year,
      schoolClass: classId,
      student: ines.id,
      years: years,
      classes: classes,
      students: students,
      appreciations: appreciations,
      minimalLoading: Duration.zero,
      autosaveDelay: const Duration(milliseconds: 10),
    )..watch();
    await pumpEventQueue();
  });

  tearDown(() => cubit.close());

  AppreciationEditing editing() => cubit.state as AppreciationEditing;

  Appreciation savedLast() =>
      verify(() => appreciations.saveAppreciation(teacher, year, classId, captureAny())).captured.last as Appreciation;

  test('opens the student with the sorted class', () {
    expect(editing().current.id, ines.id);
    expect(editing().students.map((Student s) => s.lastName), <String>['Benali', 'Martin']);
    expect(editing().text, '');
  });

  test('saves a draft a moment after typing', () async {
    cubit.edit('Inès participe');
    await Future<void>.delayed(const Duration(milliseconds: 30));
    final Appreciation saved = savedLast();
    expect((saved.text, saved.status), ('Inès participe', AppreciationStatus.draft));
  });

  test('adds a dictation to the text and saves it', () async {
    cubit.edit('Bon trimestre.');
    await cubit.applyDictation('continuez ainsi', replace: false);
    expect(editing().text, 'Bon trimestre. Continuez ainsi');
    await cubit.applyDictation('tout autre chose', replace: true);
    expect(editing().text, 'Tout autre chose');
  });

  test('validates and moves to the next student with her saved text', () async {
    cubit.edit('Excellent trimestre.');
    expect(await cubit.validateAndNext(), ValidationResult.nextStudent);
    final Appreciation saved = savedLast();
    expect((saved.student, saved.status), (ines.id, AppreciationStatus.done));
    expect(editing().current.id, lea.id);
    expect(editing().text, 'Bon trimestre.');
  });

  test('does not save an untouched empty appreciation', () async {
    await cubit.next();
    verifyNever(() => appreciations.saveAppreciation(any(), any(), any(), any()));
    expect(editing().current.id, lea.id);
  });

  test('says the class is completed when the last appreciation to write is validated', () async {
    cubit.edit('Excellent trimestre.');
    await cubit.validateAndNext();
    expect(await cubit.validateAndNext(), ValidationResult.classCompleted);
  });

  test('stays on the last student when the class was already completed', () async {
    cubit.edit('Excellent trimestre.');
    await cubit.validateAndNext();
    await cubit.validateAndNext();
    await cubit.previous();
    await cubit.next();
    expect(await cubit.validateAndNext(), ValidationResult.lastStudent);
  });

  test('goes back to the list after the last student when others are left to write', () async {
    await cubit.next();
    expect(await cubit.validateAndNext(), ValidationResult.lastStudent);
    expect(editing().current.id, lea.id);
  });
}
