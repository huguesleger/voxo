import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';

abstract interface class ExportRepository {
  TaskEither<AppFailure, Unit> share(ExportDocument document);
}
