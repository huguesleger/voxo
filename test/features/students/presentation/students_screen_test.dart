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

  Future<StudentsCubit> pumpWith(WidgetTester tester, List<Student> list, List<Appreciation> appreciations) async {
    final MockSchoolYearRepository years = MockSchoolYearRepository();
    final MockClassesRepository classes = MockClassesRepository();
    final MockStudentsRepository students = MockStudentsRepository();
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
}
