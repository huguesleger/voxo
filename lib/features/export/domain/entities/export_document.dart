import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/domain/entities/export_sheet.dart';

typedef ExportHeaders = ({String lastName, String firstName, String appreciation});

final class ExportDocument {
  const ExportDocument({required this.fileName, required this.format, required this.headers, required this.sheets});

  final String fileName;
  final ExportFormat format;
  final ExportHeaders headers;
  final List<ExportSheet> sheets;
}
