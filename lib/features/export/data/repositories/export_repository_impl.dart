import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/export/data/data_sources/share_data_source.dart';
import 'package:voxo/features/export/data/writers/ods_writer.dart';
import 'package:voxo/features/export/data/writers/xlsx_writer.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/domain/export_repository.dart';

const String _xlsxMimeType = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

final class ExportRepositoryImpl implements ExportRepository {
  const ExportRepositoryImpl(this._share);

  final ShareDataSource _share;

  @override
  TaskEither<AppFailure, Unit> share(ExportDocument document) => switch (document.format) {
    ExportFormat.xlsx => _share.shareFile(
      () => writeXlsx(document.headers, document.sheets),
      document.fileName,
      _xlsxMimeType,
    ),
    ExportFormat.ods => _share.shareFile(
      () => writeOds(document.headers, document.sheets),
      document.fileName,
      odsMimeType,
    ),
  };
}
