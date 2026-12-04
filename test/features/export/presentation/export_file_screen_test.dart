import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/export/domain/entities/export_file.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/domain/entities/file_save_outcome.dart';
import 'package:voxo/features/export/domain/export_failure.dart';
import 'package:voxo/features/export/domain/export_repository.dart';
import 'package:voxo/features/export/presentation/bloc/export_file_cubit.dart';
import 'package:voxo/features/export/presentation/export_file_screen.dart';
import 'package:voxo/features/export/presentation/exported_file.dart';

import '../../../helpers/pump_screen.dart';

class MockExportRepository extends Mock implements ExportRepository {}

void main() {
  final ExportFile file = ExportFile(fileName: 'Appreciations_5eB_T1.xlsx', mimeType: 'x', bytes: Uint8List(1));
  late MockExportRepository export;

  setUp(() {
    export = MockExportRepository();
    when(() => export.share(file)).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    when(() => export.save(file)).thenReturn(TaskEither<AppFailure, FileSaveOutcome>.right(FileSaveOutcome.saved));
  });

  Future<void> pump(WidgetTester tester, Option<String> className) => pumpScreen(
    tester,
    BlocProvider<ExportFileCubit>(
      create: (_) => ExportFileCubit(file: file, export: export),
      child: ExportFileScreen(
        exported: ExportedFile(
          file: file,
          className: className,
          students: 4,
          appreciations: 4,
          format: ExportFormat.xlsx,
        ),
      ),
    ),
  );

  testWidgets('shows the file ready for the class with its summary', (WidgetTester tester) async {
    await pump(tester, const Some('5e B'));

    expect(find.text('Fichier prêt !'), findsOneWidget);
    expect(find.text('Les appréciations de la 5e B ont été exportées.', findRichText: true), findsOneWidget);
    expect(find.text('Appreciations_5eB_T1.xlsx'), findsOneWidget);
    expect(find.text('4 élèves · 4 appréciations · Excel'), findsOneWidget);
    expect(find.text('XLSX'), findsOneWidget);
    expect(find.textContaining('Astuce'), findsOneWidget);
    expect(find.text('Terminé'), findsNothing);
  });

  testWidgets('speaks of every class after the export of the year', (WidgetTester tester) async {
    await pump(tester, const None());

    expect(
      find.text('Les appréciations de toutes vos classes ont été exportées.', findRichText: true),
      findsOneWidget,
    );
  });

  testWidgets('shares the file and saves it with a confirmation', (WidgetTester tester) async {
    await pump(tester, const Some('5e B'));

    await tester.tap(find.text('Partager le fichier'));
    await tester.pump();
    verify(() => export.share(file)).called(1);

    await tester.tap(find.byIcon(VxIcons.folder));
    await tester.pump();
    verify(() => export.save(file)).called(1);
    expect(find.text('Fichier enregistré'), findsOneWidget);
  });

  testWidgets('offers to retry a failed share', (WidgetTester tester) async {
    when(() => export.share(file)).thenReturn(TaskEither<AppFailure, Unit>.left(const ExportShareFailure()));
    await pump(tester, const Some('5e B'));

    await tester.tap(find.text('Partager le fichier'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Le partage a échoué'), findsOneWidget);
    expect(find.text('Votre fichier est toujours prêt'), findsOneWidget);

    await tester.tap(find.text('Réessayer'));
    await tester.pump();
    verify(() => export.share(file)).called(2);
  });
}
