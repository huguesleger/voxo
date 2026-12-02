import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/appreciations/presentation/appreciation_screen.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

import '../../../helpers/pump_screen.dart';
import '../../classes/classes_fixtures.dart';
import '../../students/students_fixtures.dart';

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

class MockClassesRepository extends Mock implements ClassesRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

class MockAppreciationsRepository extends Mock implements AppreciationsRepository {}

void main() {
  const SchoolYearId year = SchoolYearId('2026-2027');
  const ClassId classId = ClassId('4e B');
  final Student ines = student('Inès', 'Benali');
  final Student lea = student('Léa', 'Martin');

  setUpAll(() {
    registerFallbackValue(const AccountId('x'));
    registerFallbackValue(const SchoolYearId('x'));
    registerFallbackValue(const ClassId('x'));
    registerFallbackValue(
      const Appreciation(student: StudentId('x'), period: Period.t1, text: '', status: AppreciationStatus.draft),
    );
  });

  Future<void> pumpSheet(WidgetTester tester) async {
    final MockSchoolYearRepository years = MockSchoolYearRepository();
    final MockClassesRepository classes = MockClassesRepository();
    final MockStudentsRepository students = MockStudentsRepository();
    final MockAppreciationsRepository appreciations = MockAppreciationsRepository();
    when(
      () => years.watchYears(teacher),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<SchoolYear>>>.value(right(<SchoolYear>[schoolYear()])));
    when(
      () => classes.watchClass(teacher, year, classId),
    ).thenAnswer((_) => Stream<Either<AppFailure, Option<SchoolClass>>>.value(right(Some(schoolClass('4e B')))));
    when(
      () => students.watchStudents(teacher, year, classId),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Student>>>.value(right(<Student>[lea, ines])));
    when(
      () => appreciations.watchAppreciations(teacher, year, classId, Period.t1),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Appreciation>>>.value(right(const <Appreciation>[])));
    when(
      () => appreciations.saveAppreciation(any(), any(), any(), any()),
    ).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    final AppreciationCubit cubit = AppreciationCubit(
      teacher: teacher,
      year: year,
      schoolClass: classId,
      student: ines.id,
      years: years,
      classes: classes,
      students: students,
      appreciations: appreciations,
      minimalLoading: Duration.zero,
    )..watch();
    await pumpScreen(tester, BlocProvider<AppreciationCubit>.value(value: cubit, child: const AppreciationScreen()));
    await tester.pump();
    await tester.pump();
  }

  testWidgets('shows the student, an empty appreciation and a disabled validation', (WidgetTester tester) async {
    await pumpSheet(tester);
    expect(find.text('Élève 1 sur 2'), findsOneWidget);
    expect(find.text('Inès Benali'), findsOneWidget);
    expect(find.text('4e B · 1er trimestre'), findsOneWidget);
    expect(find.text('0 / 400 caractères'), findsOneWidget);
    expect(find.text('Dicter l’appréciation'), findsOneWidget);
    expect(tester.widget<VxActionBar>(find.byType(VxActionBar)).enabled, isFalse);
    expect(find.text('Suivant : Léa Martin'), findsOneWidget);
  });

  testWidgets('skips to the next student', (WidgetTester tester) async {
    await pumpSheet(tester);
    await tester.tap(find.text('Passer cet élève pour l’instant'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Élève 2 sur 2'), findsOneWidget);
    expect(find.text('Léa Martin'), findsOneWidget);
  });
}
