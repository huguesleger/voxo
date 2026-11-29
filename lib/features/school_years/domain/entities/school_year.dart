import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';

extension type const SchoolYearId(String value) {}

final class SchoolYear {
  const SchoolYear({
    required this.id,
    required this.label,
    required this.periodKind,
    required this.characterLimit,
    required this.activePeriod,
  });

  final SchoolYearId id;
  final String label;
  final PeriodKind periodKind;
  final Option<int> characterLimit;
  final Period activePeriod;
}
