part of 'package:voxo/features/export/presentation/bloc/export_cubit.dart';

@immutable
sealed class ExportState {
  const ExportState();
}

final class ExportLoading extends ExportState {
  const ExportLoading();
}

final class ExportEmpty extends ExportState {
  const ExportEmpty();
}

final class ExportReady extends ExportState {
  const ExportReady({
    required this.year,
    required this.classes,
    required this.data,
    required this.selected,
    required this.format,
    required this.failure,
  });

  final SchoolYear year;
  final List<SchoolClass> classes;
  final Map<ClassId, ClassProgress> data;
  final ClassId selected;
  final ExportFormat format;
  final Option<AppFailure> failure;

  ExportReady copyWith({
    SchoolYear? year,
    List<SchoolClass>? classes,
    Map<ClassId, ClassProgress>? data,
    ClassId? selected,
    ExportFormat? format,
    Option<AppFailure>? failure,
  }) => ExportReady(
    year: year ?? this.year,
    classes: classes ?? this.classes,
    data: data ?? this.data,
    selected: selected ?? this.selected,
    format: format ?? this.format,
    failure: failure ?? this.failure,
  );
}

final class ExportFailed extends ExportState {
  const ExportFailed(this.failure);
  final AppFailure failure;
}
