part of 'package:voxo/features/export/presentation/bloc/export_file_cubit.dart';

@immutable
sealed class ExportFileState {
  const ExportFileState();
}

final class ExportFileIdle extends ExportFileState {
  const ExportFileIdle();
}

final class ExportFileSaved extends ExportFileState {
  const ExportFileSaved();
}

final class ExportFileFailed extends ExportFileState {
  const ExportFileFailed(this.failure, this.action);
  final AppFailure failure;
  final ExportFileAction action;
}
