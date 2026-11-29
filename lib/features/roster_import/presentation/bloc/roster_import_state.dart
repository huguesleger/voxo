part of 'package:voxo/features/roster_import/presentation/bloc/roster_import_cubit.dart';

@immutable
sealed class RosterImportState {
  const RosterImportState();
}

final class RosterChoosing extends RosterImportState {
  const RosterChoosing(this.failure);
  final Option<AppFailure> failure;
}

final class RosterReading extends RosterImportState {
  const RosterReading();
}

final class RosterPreview extends RosterImportState {
  const RosterPreview({required this.drafts, required this.existing, required this.failure});

  final List<StudentDraft> drafts;
  final List<Student> existing;
  final Option<AppFailure> failure;

  RosterPreview copyWith({List<Student>? existing, Option<AppFailure>? failure}) =>
      RosterPreview(drafts: drafts, existing: existing ?? this.existing, failure: failure ?? this.failure);
}

final class RosterSaving extends RosterImportState {
  const RosterSaving();
}

final class RosterImported extends RosterImportState {
  const RosterImported(this.count);
  final int count;
}
