import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/students_repository.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/students_screen.dart';

import '../../../helpers/pump_screen.dart';
import '../../classes/classes_fixtures.dart';
import '../students_fixtures.dart';

class MockClassesRepository extends Mock implements ClassesRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

void main() {
  const SchoolYearId year = SchoolYearId('2026-2027');
  const ClassId classId = ClassId('4e B');

  Future<void> pumpWith(WidgetTester tester, List<Student> list) async {
    final MockClassesRepository classes = MockClassesRepository();
    final MockStudentsRepository students = MockStudentsRepository();
    when(
      () => classes.watchClass(teacher, year, classId),
    ).thenAnswer((_) => Stream<Either<AppFailure, Option<SchoolClass>>>.value(right(Some(schoolClass('4e B')))));
    when(
      () => students.watchStudents(teacher, year, classId),
    ).thenAnswer((_) => Stream<Either<AppFailure, List<Student>>>.value(right(list)));
    final StudentsCubit cubit = StudentsCubit(
      teacher: teacher,
      year: year,
      schoolClass: classId,
      classes: classes,
      students: students,
      minimalLoading: Duration.zero,
    )..watch();
    await pumpScreen(
      tester,
      BlocProvider<StudentsCubit>.value(
        value: cubit,
        child: const StudentsScreen(
          target: RosterImportPageRoute(yearId: '2026-2027', classId: '4e B'),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('lists the present students and the departed ones apart', (WidgetTester tester) async {
    await pumpWith(tester, <Student>[
      student('Léa', 'Martin'),
      student('Inès', 'Benali'),
      student('Hugo', 'Moreau', archived: true),
    ]);
    expect(find.text('4e B'), findsOneWidget);
    expect(find.text('2 élèves'), findsOneWidget);
    expect(find.text('Inès Benali'), findsOneWidget);
    expect(find.text('LM'), findsOneWidget);
    expect(find.text('Ont quitté la classe'), findsOneWidget);
    expect(find.text('Parti'), findsOneWidget);
    expect(find.text('Ajouter un élève'), findsOneWidget);
  });

  testWidgets('filters the list as the teacher types', (WidgetTester tester) async {
    await pumpWith(tester, <Student>[student('Léa', 'Martin'), student('Inès', 'Benali')]);
    await tester.enterText(find.byType(TextField), 'ines');
    await tester.pump();
    expect(find.text('Inès Benali'), findsOneWidget);
    expect(find.text('Léa Martin'), findsNothing);
  });

  testWidgets('invites to add students to an empty class', (WidgetTester tester) async {
    await pumpWith(tester, const <Student>[]);
    expect(find.text('Aucun élève'), findsOneWidget);
    expect(find.text('Aucun élève dans cette classe'), findsOneWidget);
  });
}
