import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/use_cases/watch_year_overview.dart';
import 'package:voxo/features/export/domain/export_repository.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';
import 'package:voxo/features/export/presentation/export_screen.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

import '../../../helpers/pump_screen.dart';
import '../../classes/classes_fixtures.dart';

class MockSchoolYearRepository extends Mock implements SchoolYearRepository {}

class MockClassesRepository extends Mock implements ClassesRepository {}

class MockStudentsRepository extends Mock implements StudentsRepository {}

class MockAppreciationsRepository extends Mock implements AppreciationsRepository {}

class MockExportRepository extends Mock implements ExportRepository {}

void main() {
  testWidgets('shows a skeleton of the three steps while loading', (WidgetTester tester) async {
    final ExportCubit cubit = ExportCubit(
      teacher: teacher,
      year: const None(),
      initialClass: const None(),
      overview: WatchYearOverview(
        years: MockSchoolYearRepository(),
        classes: MockClassesRepository(),
        students: MockStudentsRepository(),
        appreciations: MockAppreciationsRepository(),
      ),
      export: MockExportRepository(),
      minimalLoading: Duration.zero,
    );
    await pumpScreen(tester, BlocProvider<ExportCubit>.value(value: cubit, child: const ExportScreen()));
    expect(find.byType(VxSkeletonizer), findsOneWidget);
    expect(find.byType(VxStepTitle), findsNWidgets(3));
  });
}
