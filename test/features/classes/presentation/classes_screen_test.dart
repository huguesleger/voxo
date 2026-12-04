import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/use_cases/watch_year_overview.dart';
import 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';
import 'package:voxo/features/classes/presentation/classes_screen.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

import '../../../helpers/pump_screen.dart';
import '../../students/students_fixtures.dart';
import '../classes_fixtures.dart';

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

class MockClassesRepository extends Mock implements ClassesRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

class MockAppreciationsRepository extends Mock implements AppreciationsRepository {}

void main() {
  final Student lea = student('Léa', 'Martin');
  final Student hugo = student('Hugo', 'Moreau');

  setUpAll(() {
    registerFallbackValue(const SchoolYearId('x'));
    registerFallbackValue(const ClassId('x'));
    registerFallbackValue(Period.t1);
  });

  Future<void> pumpWith(
    WidgetTester tester,
    List<SchoolYear> years,
    List<SchoolClass> classes, {
    Map<String, List<Student>> students = const <String, List<Student>>{},
    Map<String, List<Appreciation>> appreciations = const <String, List<Appreciation>>{},
  }) async {
    final MockSchoolYearRepository yearRepository = MockSchoolYearRepository();
    final MockClassesRepository classRepository = MockClassesRepository();
    final MockStudentsRepository studentRepository = MockStudentsRepository();
    final MockAppreciationsRepository appreciationRepository = MockAppreciationsRepository();
    when(
      () => yearRepository.watchYears(teacher),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<SchoolYear>>>.value(right(years)));
    when(
      () => classRepository.watchClasses(teacher, any()),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<SchoolClass>>>.value(right(classes)));
    when(() => studentRepository.watchStudents(teacher, any(), any())).thenAnswer(
      (Invocation invocation) => Stream<Either<AppFailure, List<Student>>>.value(
        right(students[(invocation.positionalArguments[2] as ClassId).value] ?? const <Student>[]),
      ),
    );
    when(() => appreciationRepository.watchAppreciations(teacher, any(), any(), any())).thenAnswer(
      (Invocation invocation) => Stream<Either<AppFailure, List<Appreciation>>>.value(
        right(appreciations[(invocation.positionalArguments[2] as ClassId).value] ?? const <Appreciation>[]),
      ),
    );
    final ClassesCubit cubit = ClassesCubit(
      teacher: teacher,
      overview: WatchYearOverview(
        years: yearRepository,
        classes: classRepository,
        students: studentRepository,
        appreciations: appreciationRepository,
      ),
      years: yearRepository,
      classes: classRepository,
      minimalLoading: Duration.zero,
    )..watch();
    await pumpScreen(tester, BlocProvider<ClassesCubit>.value(value: cubit, child: const ClassesScreen()));
    await tester.pump();
    await tester.pump();
  }

  Appreciation appreciation(Student student, AppreciationStatus status) =>
      Appreciation(student: student.id, period: Period.t1, text: 'Bon trimestre.', status: status);

  testWidgets('asks to prepare the year', (WidgetTester tester) async {
    await pumpWith(tester, const <SchoolYear>[], const <SchoolClass>[]);
    expect(find.text('Préparez votre année'), findsOneWidget);
    expect(find.text('Nouvelle classe'), findsNothing);
  });

  testWidgets('shows the empty state with the period and the new class action', (WidgetTester tester) async {
    await pumpWith(tester, <SchoolYear>[schoolYear()], const <SchoolClass>[]);
    expect(find.text('Mes classes'), findsOneWidget);
    expect(find.text('1er trimestre'), findsOneWidget);
    expect(find.text('Aucune classe pour l’instant'), findsOneWidget);
    expect(find.text('Créer ma première classe'), findsOneWidget);
    expect(find.text('Nouvelle classe'), findsNothing);
  });

  testWidgets('sums up the period and shows the progress of each class', (WidgetTester tester) async {
    await pumpWith(
      tester,
      <SchoolYear>[schoolYear()],
      <SchoolClass>[schoolClass('4e B'), schoolClass('6e A'), schoolClass('3e A')],
      students: <String, List<Student>>{
        '4e B': <Student>[lea, hugo],
        '6e A': <Student>[student('Inès', 'Benali')],
        '3e A': <Student>[student('Zoé', 'Roux')],
      },
      appreciations: <String, List<Appreciation>>{
        '4e B': <Appreciation>[appreciation(lea, AppreciationStatus.done)],
        '6e A': <Appreciation>[appreciation(student('Inès', 'Benali'), AppreciationStatus.done)],
      },
    );
    expect(find.text('2 / 4 appréciations rédigées', findRichText: true), findsOneWidget);
    expect(find.text('Vos classes · 3'), findsOneWidget);
    expect(find.text('Reprendre là où vous en étiez'), findsOneWidget);
    expect(find.text('4e B · Hugo Moreau'), findsOneWidget);
    expect(find.text('1 / 2 appréciations'), findsOneWidget);
    expect(find.text('En cours'), findsOneWidget);
    expect(find.text('Terminée'), findsOneWidget);
    expect(find.text('À commencer'), findsOneWidget);
    expect(find.text('Nouvelle classe'), findsOneWidget);
  });

  testWidgets('invites to import the list of an empty class', (WidgetTester tester) async {
    await pumpWith(tester, <SchoolYear>[schoolYear()], <SchoolClass>[schoolClass('4e A')]);
    expect(find.text('Vide'), findsOneWidget);
    expect(find.text('Aucun élève'), findsOneWidget);
    expect(find.text('Importer la liste'), findsOneWidget);
  });

  testWidgets('shows skeletons of the header, the resume card and the classes while loading', (
    WidgetTester tester,
  ) async {
    final MockSchoolYearRepository years = MockSchoolYearRepository();
    final MockClassesRepository classes = MockClassesRepository();
    final ClassesCubit cubit = ClassesCubit(
      teacher: teacher,
      overview: WatchYearOverview(
        years: years,
        classes: classes,
        students: MockStudentsRepository(),
        appreciations: MockAppreciationsRepository(),
      ),
      years: years,
      classes: classes,
      minimalLoading: Duration.zero,
    );
    await pumpScreen(tester, BlocProvider<ClassesCubit>.value(value: cubit, child: const ClassesScreen()));
    expect(find.text('Mes classes'), findsOneWidget);
    expect(find.byType(VxSkeletonizer), findsNWidgets(4));
    expect(find.text('Reprendre là où vous en étiez'), findsOneWidget);
  });
}
