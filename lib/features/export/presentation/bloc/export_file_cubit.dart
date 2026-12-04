import 'package:flutter/foundation.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/export/domain/entities/export_file.dart';
import 'package:voxo/features/export/domain/entities/file_save_outcome.dart';
import 'package:voxo/features/export/domain/export_repository.dart';
import 'package:voxo/features/export/presentation/bloc/export_file_action.dart';

export 'package:voxo/features/export/presentation/bloc/export_file_action.dart';

part 'package:voxo/features/export/presentation/bloc/export_file_state.dart';

final class ExportFileCubit extends SafeCubit<ExportFileState> {
  ExportFileCubit({required ExportFile file, ExportRepository? export})
    : _file = file,
      _export = export ?? getIt.get<ExportRepository>(),
      super(const ExportFileIdle());

  final ExportFile _file;
  final ExportRepository _export;

  Future<void> share() {
    emit(const ExportFileIdle());
    return _export
        .share(_file)
        .match<ExportFileState>(
          (AppFailure failure) => ExportFileFailed(failure, ExportFileAction.share),
          (_) => const ExportFileIdle(),
        )
        .map(emit)
        .run();
  }

  Future<void> retry(ExportFileAction action) => switch (action) {
    ExportFileAction.share => share(),
    ExportFileAction.save => save(),
  };

  Future<void> save() {
    emit(const ExportFileIdle());
    return _export
        .save(_file)
        .match<ExportFileState>(
          (AppFailure failure) => ExportFileFailed(failure, ExportFileAction.save),
          (FileSaveOutcome outcome) => switch (outcome) {
            FileSaveOutcome.saved => const ExportFileSaved(),
            FileSaveOutcome.cancelled => const ExportFileIdle(),
          },
        )
        .map(emit)
        .run();
  }
}
