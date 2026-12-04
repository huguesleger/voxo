import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/domain/entities/export_file.dart';
import 'package:voxo/features/export/domain/entities/file_save_outcome.dart';

abstract interface class ExportRepository {
  TaskEither<AppFailure, ExportFile> build(ExportDocument document);

  TaskEither<AppFailure, Unit> share(ExportFile file);

  TaskEither<AppFailure, FileSaveOutcome> save(ExportFile file);
}
