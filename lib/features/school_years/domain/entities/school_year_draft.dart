import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';

final class SchoolYearDraft {
  const SchoolYearDraft({required this.label, required this.periodKind, required this.characterLimit});

  final String label;
  final PeriodKind periodKind;
  final Option<int> characterLimit;
}
