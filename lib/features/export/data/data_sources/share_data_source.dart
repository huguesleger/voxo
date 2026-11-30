import 'dart:developer';
import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:share_plus/share_plus.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/export/domain/export_failure.dart';

final class ShareDataSource {
  TaskEither<AppFailure, Unit> shareFile(Uint8List Function() build, String fileName, String mimeType) =>
      TaskEither<AppFailure, Unit>.tryCatch(
        () async {
          await SharePlus.instance.share(
            ShareParams(
              files: <XFile>[XFile.fromData(build(), mimeType: mimeType, name: fileName)],
              fileNameOverrides: <String>[fileName],
            ),
          );
          return unit;
        },
        (Object error, StackTrace stack) {
          log('share', name: 'voxo.export', stackTrace: stack);
          return const ExportShareFailure();
        },
      );
}
