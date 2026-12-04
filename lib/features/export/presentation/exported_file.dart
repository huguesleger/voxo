import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/export/domain/entities/export_file.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';

final class ExportedFile {
  const ExportedFile({
    required this.file,
    required this.className,
    required this.students,
    required this.appreciations,
    required this.format,
  });

  final ExportFile file;
  final Option<String> className;
  final int students;
  final int appreciations;
  final ExportFormat format;
}
