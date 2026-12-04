import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/export/data/data_sources/save_file_data_source.dart';
import 'package:voxo/features/export/data/data_sources/share_data_source.dart';
import 'package:voxo/features/export/data/data_sources/spreadsheet_data_source.dart';
import 'package:voxo/features/export/data/writers/ods_writer.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/domain/entities/export_file.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/domain/entities/file_save_outcome.dart';
import 'package:voxo/features/export/domain/export_repository.dart';

const String _xlsxMimeType = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

final class ExportRepositoryImpl implements ExportRepository {
  const ExportRepositoryImpl(this._spreadsheet, this._share, this._save);

  final SpreadsheetDataSource _spreadsheet;
  final ShareDataSource _share;
  final SaveFileDataSource _save;

  @override
  TaskEither<AppFailure, ExportFile> build(ExportDocument document) => _spreadsheet
      .write(document)
      .map(
        (Uint8List bytes) => ExportFile(
          fileName: document.fileName,
          mimeType: switch (document.format) {
            ExportFormat.xlsx => _xlsxMimeType,
            ExportFormat.ods => odsMimeType,
          },
          bytes: bytes,
        ),
      );

  @override
  TaskEither<AppFailure, Unit> share(ExportFile file) => _share.shareFile(file.bytes, file.fileName, file.mimeType);

  @override
  TaskEither<AppFailure, FileSaveOutcome> save(ExportFile file) => _save
      .saveFile(file.bytes, file.fileName, file.mimeType)
      .map((Option<Uri> uri) => uri.match(() => FileSaveOutcome.cancelled, (_) => FileSaveOutcome.saved));
}
