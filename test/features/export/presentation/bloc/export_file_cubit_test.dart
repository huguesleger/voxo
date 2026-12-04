import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/export/domain/entities/export_file.dart';
import 'package:voxo/features/export/domain/entities/file_save_outcome.dart';
import 'package:voxo/features/export/domain/export_failure.dart';
import 'package:voxo/features/export/domain/export_repository.dart';
import 'package:voxo/features/export/presentation/bloc/export_file_cubit.dart';

class MockExportRepository extends Mock implements ExportRepository {}

void main() {
  final ExportFile file = ExportFile(fileName: 'Appreciations_5eB_T1.xlsx', mimeType: 'x', bytes: Uint8List(1));
  late MockExportRepository export;

  setUpAll(() => registerFallbackValue(file));

  setUp(() => export = MockExportRepository());

  blocTest<ExportFileCubit, ExportFileState>(
    'shares the file',
    setUp: () => when(() => export.share(file)).thenReturn(TaskEither<AppFailure, Unit>.right(unit)),
    build: () => ExportFileCubit(file: file, export: export),
    act: (ExportFileCubit cubit) => cubit.share(),
    expect: () => <Matcher>[isA<ExportFileIdle>()],
    verify: (_) => verify(() => export.share(file)).called(1),
  );

  blocTest<ExportFileCubit, ExportFileState>(
    'says the file is saved, and says nothing when the choice is cancelled',
    setUp: () => when(
      () => export.save(file),
    ).thenReturn(TaskEither<AppFailure, FileSaveOutcome>.right(FileSaveOutcome.saved)),
    build: () => ExportFileCubit(file: file, export: export),
    act: (ExportFileCubit cubit) async {
      await cubit.save();
      when(
        () => export.save(file),
      ).thenReturn(TaskEither<AppFailure, FileSaveOutcome>.right(FileSaveOutcome.cancelled));
      await cubit.save();
    },
    expect: () => <Matcher>[isA<ExportFileIdle>(), isA<ExportFileSaved>(), isA<ExportFileIdle>()],
  );

  blocTest<ExportFileCubit, ExportFileState>(
    'shows the failure of the save',
    setUp: () => when(
      () => export.save(file),
    ).thenReturn(TaskEither<AppFailure, FileSaveOutcome>.left(const ExportSaveFailure())),
    build: () => ExportFileCubit(file: file, export: export),
    act: (ExportFileCubit cubit) => cubit.save(),
    expect: () => <Matcher>[
      isA<ExportFileIdle>(),
      isA<ExportFileFailed>()
          .having((ExportFileFailed s) => s.failure, 'failure', const ExportSaveFailure())
          .having((ExportFileFailed s) => s.action, 'action', ExportFileAction.save),
    ],
  );
}
