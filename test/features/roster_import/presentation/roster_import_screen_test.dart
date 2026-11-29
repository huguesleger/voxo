import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_table.dart';
import 'package:voxo/features/roster_import/domain/roster_repository.dart';
import 'package:voxo/features/roster_import/presentation/bloc/roster_import_cubit.dart';
import 'package:voxo/features/roster_import/presentation/roster_import_screen.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

import '../../../helpers/pump_screen.dart';
import '../../classes/classes_fixtures.dart';
import '../../students/students_fixtures.dart';

class MockRosterRepository extends Mock implements RosterRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

void main() {
  testWidgets('previews a Pronote file with the accommodations', (WidgetTester tester) async {
    final MockStudentsRepository students = MockStudentsRepository();
    final MockRosterRepository roster = MockRosterRepository();
    when(() => roster.pickRoster()).thenReturn(
      TaskEither<AppFailure, Option<RosterTable>>.right(
        const Some(
          RosterTable(<List<String>>[
            <String>['Élèves', ''],
            <String>['MARTIN Léa', ''],
            <String>['MOREAU Hugo', 'PAP, PAP'],
            <String>['BENALI Inès', ''],
          ]),
        ),
      ),
    );
    when(() => students.watchStudents(teacher, const SchoolYearId('y'), const ClassId('c'))).thenAnswer(
      (_) => Stream<Either<AppFailure, List<Student>>>.value(right(<Student>[student('Léa', 'MARTIN')])),
    );
    final RosterImportCubit cubit = RosterImportCubit(
      teacher: teacher,
      year: const SchoolYearId('y'),
      schoolClass: const ClassId('c'),
      roster: roster,
      students: students,
      minimalLoading: Duration.zero,
    )..watchExisting();
    await pumpScreen(tester, BlocProvider<RosterImportCubit>.value(value: cubit, child: const RosterImportScreen()));
    expect(find.text('Choisir le fichier CSV'), findsOneWidget);

    await tester.tap(find.text('Choisir le fichier CSV'));
    await tester.pump();

    expect(find.text('2 nouveaux élèves'), findsOneWidget);
    expect(find.text('1 déjà dans la classe, ignorés'), findsOneWidget);
    expect(find.text('Hugo MOREAU'), findsOneWidget);
    expect(find.text('Déjà là'), findsOneWidget);
    expect(find.text('PAP'), findsOneWidget);
    expect(find.text('Ajouter 2 élèves'), findsOneWidget);
  });
}
