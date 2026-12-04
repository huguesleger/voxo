import 'package:flutter/material.dart';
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
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_content.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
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
    registerFallbackValue(const StudentDraft(lastName: 'x', firstName: 'x'));
    registerFallbackValue(
      const Appreciation(student: StudentId('x'), period: Period.t1, text: '', status: AppreciationStatus.draft),
    );
  });

  Future<MockStudentsRepository> pumpSheet(WidgetTester tester) async {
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
    return students;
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
    expect(find.text('Brouillon gardé'), findsNothing);
  });

  testWidgets('says the draft is kept when skipping a written student', (WidgetTester tester) async {
    await pumpSheet(tester);
    await tester.enterText(find.byType(TextField), 'Bon trimestre.');
    await tester.pump();
    await tester.tap(find.text('Passer cet élève pour l’instant'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Brouillon gardé'), findsOneWidget);
    expect(find.text('Vous pourrez y revenir plus tard'), findsOneWidget);
  });

  testWidgets('confirms the saved appreciation with the student and the class', (WidgetTester tester) async {
    await pumpSheet(tester);
    await tester.enterText(find.byType(TextField), 'Bon trimestre.');
    await tester.pump();
    await tester.tap(find.byType(VxActionBar));
    await tester.pump();
    await tester.pump();
    expect(find.text('Appréciation enregistrée'), findsOneWidget);
    expect(find.text('Inès Benali · 4e B'), findsOneWidget);
    expect(find.text('Élève 2 sur 2'), findsOneWidget);
  });

  testWidgets('deletes the student from the edit sheet once confirmed', (WidgetTester tester) async {
    final MockStudentsRepository students = await pumpSheet(tester);
    when(
      () => students.deleteStudent(teacher, year, classId, ines.id),
    ).thenReturn(TaskEither<AppFailure, Unit>.right(unit));

    expect(find.text('Supprimer l’élève'), findsNothing);
    await tester.ensureVisible(find.text('Modifier l’élève'));
    await tester.tap(find.text('Modifier l’élève'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer l’élève'));
    await tester.pumpAndSettle();
    expect(find.text('Supprimer Inès Benali ?'), findsOneWidget);
    await tester.tap(find.text('Supprimer l’élève').last);
    await tester.pumpAndSettle();
    verify(() => students.deleteStudent(teacher, year, classId, ines.id)).called(1);
  });

  testWidgets('edits the student from the sheet', (WidgetTester tester) async {
    final MockStudentsRepository students = await pumpSheet(tester);
    when(
      () => students.updateStudent(teacher, year, classId, ines.id, any()),
    ).thenReturn(TaskEither<AppFailure, Unit>.right(unit));

    await tester.ensureVisible(find.text('Modifier l’élève'));
    await tester.tap(find.text('Modifier l’élève'));
    await tester.pumpAndSettle();
    expect(find.text('Enregistrer'), findsOneWidget);
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();
    verify(() => students.updateStudent(teacher, year, classId, ines.id, any())).called(1);
  });

  testWidgets('shows skeletons of the student and the appreciation while loading', (WidgetTester tester) async {
    final AppreciationCubit cubit = AppreciationCubit(
      teacher: teacher,
      year: year,
      schoolClass: classId,
      student: ines.id,
      years: MockSchoolYearRepository(),
      classes: MockClassesRepository(),
      students: MockStudentsRepository(),
      appreciations: MockAppreciationsRepository(),
      minimalLoading: Duration.zero,
    );
    await pumpScreen(tester, BlocProvider<AppreciationCubit>.value(value: cubit, child: const AppreciationScreen()));
    expect(find.byType(VxSkeletonizer), findsNWidgets(2));
    expect(find.byType(AppreciationContent), findsOneWidget);
    expect(find.text('Dicter l’appréciation'), findsOneWidget);
    expect(find.text('Redicter'), findsNothing);
  });
}
