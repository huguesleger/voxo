import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/roster_import/data/readers/csv_reader.dart';
import 'package:voxo/features/roster_import/domain/roster_failure.dart';

final class RosterFileDataSource {
  TaskEither<AppFailure, Option<List<List<String>>>> pickRows() =>
      TaskEither<AppFailure, List<PlatformFile>>.tryCatch(
        () => FilePicker.pickFiles(type: FileType.custom, allowedExtensions: <String>['csv']),
        (Object error, StackTrace stack) {
          log('pick', name: 'voxo.roster', stackTrace: stack);
          return const UnknownFailure();
        },
      ).flatMap(
        (List<PlatformFile> files) => Option<PlatformFile>.fromNullable(files.firstOrNull).match(
          () => TaskEither<AppFailure, Option<List<List<String>>>>.right(const None()),
          (PlatformFile file) => _read(file).map(Some.new),
        ),
      );

  TaskEither<AppFailure, List<List<String>>> _read(PlatformFile file) => file.extension?.toLowerCase() == 'csv'
      ? TaskEither<AppFailure, List<List<String>>>.tryCatch(
          () async => readCsv(await File(Option<String>.fromNullable(file.path).getOrElse(() => '')).readAsBytes()),
          (Object error, StackTrace stack) {
            log('read', name: 'voxo.roster', stackTrace: stack);
            return const RosterUnreadable();
          },
        )
      : TaskEither<AppFailure, List<List<String>>>.left(const RosterUnsupportedFormat());
}
