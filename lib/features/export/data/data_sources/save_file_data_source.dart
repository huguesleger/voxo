import 'dart:developer';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/export/domain/export_failure.dart';

final class SaveFileDataSource {
  TaskEither<AppFailure, Option<Uri>> saveFile(Uint8List bytes, String fileName, String mimeType) =>
      TaskEither<AppFailure, Option<Uri>>.tryCatch(
        () async => Option<Uri>.fromNullable(
          await FilePicker.saveFile(fileName: fileName, bytes: bytes, mimeType: mimeType),
        ),
        (Object error, StackTrace stack) {
          log('save', name: 'voxo.export', stackTrace: stack);
          return const ExportSaveFailure();
        },
      );
}
