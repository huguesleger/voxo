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
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/students_repository.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/bloc/students_filter.dart';
import 'package:voxo/features/students/presentation/students_screen.dart';

import '../../../helpers/pump_screen.dart';
import '../../classes/classes_fixtures.dart';
import '../students_fixtures.dart';

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

class MockClassesRepository extends Mock implements ClassesRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

class MockAppreciationsRepository extends Mock implements AppreciationsRepository {}

void main() {
  const SchoolYearId year = SchoolYearId('2026-2027');
  const ClassId classId = ClassId('4e B');
  setUpAll(() => registerFallbackValue(const SchoolClassDraft(name: 'x', subject: None())));

  late MockClassesRepository classes;
  late MockStudentsRepository students;

  setUp(() {
    classes = MockClassesRepository();
    students = MockStudentsRepository();
  });

  Future<StudentsCubit> pumpWith(WidgetTester tester, List<Student> list, List<Appreciation> appreciations) async {
    final MockSchoolYearRepository years = MockSchoolYearRepository();
    final MockAppreciationsRepository appreciationRepository = MockAppreciationsRepository();
    when(
      () => years.watchYears(teacher),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<SchoolYear>>>.value(right(<SchoolYear>[schoolYear()])));
    when(
      () => classes.watchClass(teacher, year, classId),
    ).thenAnswer((_) => Stream<Either<AppFailure, Option<SchoolClass>>>.value(right(Some(schoolClass('4e B')))));
    when(
      () => students.watchStudents(teacher, year, classId),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Student>>>.value(right(list)));
    when(
      () => appreciationRepository.watchAppreciations(teacher, year, classId, Period.t1),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Appreciation>>>.value(right(appreciations)));
    final StudentsCubit cubit = StudentsCubit(
      teacher: teacher,
      year: year,
      schoolClass: classId,
      years: years,
      classes: classes,
      students: students,
      appreciations: appreciationRepository,
      minimalLoading: Duration.zero,
    )..watch();
    await pumpScreen(
      tester,
      BlocProvider<StudentsCubit>.value(
        value: cubit,
        child: const StudentsScreen(location: (year: year, schoolClass: classId)),
      ),
    );
    await tester.pump();
    return cubit;
  }

  final Student ines = student('Inès', 'Benali');
  final Student lea = student('Léa', 'Martin');
  final Student hugo = student('Hugo', 'Moreau');

  Appreciation appreciation(Student student, AppreciationStatus status, String text) =>
      Appreciation(student: student.id, period: Period.t1, text: text, status: status);

  testWidgets('shows the progress, the filters, the status of each student and the next one', (
    WidgetTester tester,
  ) async {
    await pumpWith(
      tester,
      <Student>[ines, lea, hugo, student('Zoé', 'Roux', archived: true)],
      <Appreciation>[
        appreciation(ines, AppreciationStatus.done, 'Excellent trimestre.'),
        appreciation(lea, AppreciationStatus.draft, 'Léa a fourni un travail sérieux.'),
      ],
    );
    expect(find.text('3 élèves · 1 appréciation rédigée'), findsOneWidget);
    expect(find.text('Tous · 3'), findsOneWidget);
    expect(find.text('À faire · 2'), findsOneWidget);
    expect(find.text('Rédigées · 1'), findsOneWidget);
    expect(find.text('Excellent trimestre.'), findsOneWidget);
    expect(find.text('Brouillon'), findsOneWidget);
    expect(find.text('À rédiger'), findsNWidgets(2));
    expect(find.text('Dicter la suite'), findsOneWidget);
    expect(find.text('Prochaine : Léa Martin'), findsOneWidget);
    expect(find.text('Ont quitté la classe'), findsOneWidget);
  });

  testWidgets('filters the students still to write', (WidgetTester tester) async {
    final StudentsCubit cubit = await pumpWith(
      tester,
      <Student>[ines, lea],
      <Appreciation>[
        appreciation(ines, AppreciationStatus.done, 'Excellent trimestre.'),
      ],
    );
    expect(find.text('À faire · 1'), findsOneWidget);
    cubit.filter(StudentsFilter.todo);
    await tester.pump();
    await tester.pump();
    expect(find.text('Inès Benali'), findsNothing);
    expect(find.text('Léa Martin'), findsOneWidget);
  });

  testWidgets('filters the list as the teacher types', (WidgetTester tester) async {
    await pumpWith(tester, <Student>[lea, ines], const <Appreciation>[]);
    await tester.enterText(find.byType(TextField), 'ines');
    await tester.pump();
    expect(find.text('Inès Benali'), findsOneWidget);
    expect(find.text('Léa Martin'), findsNothing);
  });

  testWidgets('invites to import a list into an empty class', (WidgetTester tester) async {
    await pumpWith(tester, const <Student>[], const <Appreciation>[]);
    expect(find.text('Aucun élève pour l’instant'), findsOneWidget);
    expect(find.text('Ajoutez vos élèves'), findsOneWidget);
    expect(find.text('Importer une liste'), findsOneWidget);
    expect(find.text('Fichier CSV exporté de Pronote · noms et prénoms'), findsOneWidget);
    expect(find.text('Ajouter un élève'), findsOneWidget);
    expect(find.byType(VxProgressBar), findsNothing);
    expect(
      tester.widget<VxRoundIconButton>(find.widgetWithIcon(VxRoundIconButton, VxIcons.download)).enabled,
      isFalse,
    );
  });

  testWidgets('renames the class from the edit sheet', (WidgetTester tester) async {
    when(
      () => classes.updateClass(teacher, year, classId, any()),
    ).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    await pumpWith(tester, <Student>[lea], const <Appreciation>[]);

    await tester.tap(find.widgetWithIcon(VxRoundIconButton, VxIcons.edit));
    await tester.pumpAndSettle();
    expect(find.text('Modifier la classe'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, '4e B'), '4e C');
    await tester.pump();
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();
    final SchoolClassDraft draft =
        verify(() => classes.updateClass(teacher, year, classId, captureAny())).captured.single as SchoolClassDraft;
    expect(draft.name, '4e C');
  });

  testWidgets('deletes the class from the edit sheet only once confirmed', (WidgetTester tester) async {
    when(
      () => classes.deleteClass(teacher, year, classId),
    ).thenReturn(TaskEither<AppFailure, Unit>.left(const UnknownFailure()));
    await pumpWith(tester, <Student>[lea], const <Appreciation>[]);

    await tester.tap(find.widgetWithIcon(VxRoundIconButton, VxIcons.edit));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer la classe'));
    await tester.pumpAndSettle();
    expect(find.text('Supprimer la 4e B ?'), findsOneWidget);
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    verifyNever(() => classes.deleteClass(any(), any(), any()));

    await tester.tap(find.widgetWithIcon(VxRoundIconButton, VxIcons.edit));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer la classe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer la classe'));
    await tester.pumpAndSettle();
    verify(() => classes.deleteClass(teacher, year, classId)).called(1);
    expect(find.text('Léa Martin'), findsOneWidget);
  });

  testWidgets('deletes a student from the edit sheet once confirmed', (WidgetTester tester) async {
    when(
      () => students.deleteStudent(teacher, year, classId, lea.id),
    ).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    await pumpWith(tester, <Student>[lea], const <Appreciation>[]);

    await tester.longPress(find.text('Léa Martin'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer l’élève'));
    await tester.pumpAndSettle();
    expect(find.text('Supprimer Léa Martin ?'), findsOneWidget);
    await tester.tap(find.text('Supprimer l’élève'));
    await tester.pumpAndSettle();
    verify(() => students.deleteStudent(teacher, year, classId, lea.id)).called(1);
  });

  testWidgets('shows skeletons of the header, the search and the list while loading', (WidgetTester tester) async {
    final StudentsCubit cubit = StudentsCubit(
      teacher: teacher,
      year: year,
      schoolClass: classId,
      years: MockSchoolYearRepository(),
      classes: classes,
      students: students,
      appreciations: MockAppreciationsRepository(),
      minimalLoading: Duration.zero,
    );
    await pumpScreen(
      tester,
      BlocProvider<StudentsCubit>.value(
        value: cubit,
        child: const StudentsScreen(location: (year: year, schoolClass: classId)),
      ),
    );
    expect(find.byType(VxSkeletonizer), findsNWidgets(3));
    expect(find.text('Tous · 6'), findsOneWidget);
  });
}
