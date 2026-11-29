import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';
import 'package:voxo/features/classes/presentation/classes_screen.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';

import '../../../helpers/pump_screen.dart';
import '../classes_fixtures.dart';

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

class MockClassesRepository extends Mock implements ClassesRepository {}

void main() {
  setUpAll(() => registerFallbackValue(const SchoolYearId('x')));

  Future<void> pumpWith(WidgetTester tester, List<SchoolYear> years, List<SchoolClass> classes) async {
    final MockSchoolYearRepository yearRepository = MockSchoolYearRepository();
    final MockClassesRepository classRepository = MockClassesRepository();
    when(
      () => yearRepository.watchYears(teacher),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<SchoolYear>>>.value(right(years)));
    when(
      () => classRepository.watchClasses(teacher, any()),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<SchoolClass>>>.value(right(classes)));
    final ClassesCubit cubit = ClassesCubit(
      teacher: teacher,
      years: yearRepository,
      classes: classRepository,
      minimalLoading: Duration.zero,
    )..watch();
    await pumpScreen(tester, BlocProvider<ClassesCubit>.value(value: cubit, child: const ClassesScreen()));
    await tester.pump();
  }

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
    expect(find.text('Nouvelle classe'), findsOneWidget);
  });

  testWidgets('lists the classes with their level', (WidgetTester tester) async {
    await pumpWith(tester, <SchoolYear>[schoolYear()], <SchoolClass>[schoolClass('4e B')]);
    expect(find.text('4e B'), findsOneWidget);
    expect(find.text('4e'), findsOneWidget);
    expect(find.text('Français'), findsOneWidget);
  });
}
