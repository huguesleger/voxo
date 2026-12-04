import 'dart:developer';
import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/export/data/writers/ods_writer.dart';
import 'package:voxo/features/export/data/writers/xlsx_writer.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/domain/export_failure.dart';

final class SpreadsheetDataSource {
  TaskEither<AppFailure, Uint8List> write(ExportDocument document) => TaskEither<AppFailure, Uint8List>.tryCatch(
    () async => switch (document.format) {
      ExportFormat.xlsx => writeXlsx(document.headers, document.sheets),
      ExportFormat.ods => writeOds(document.headers, document.sheets),
    },
    (Object error, StackTrace stack) {
      log('write', name: 'voxo.export', stackTrace: stack);
      return const ExportBuildFailure();
    },
  );
}
