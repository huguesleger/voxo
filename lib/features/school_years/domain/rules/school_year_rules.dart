import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

const int minimumCharacterLimit = 50;
const int maximumCharacterLimit = 2000;
const int schoolYearStartMonth = DateTime.august;

const int defaultCharacterLimit = 500;

String schoolYearLabel(DateTime today) {
  final int start = today.month >= schoolYearStartMonth ? today.year : today.year - 1;
  return '$start-${start + 1}';
}

List<Period> periodsOf(PeriodKind kind) => Period.values.where((Period period) => period.kind == kind).toList();

Period firstPeriodOf(PeriodKind kind) => periodsOf(kind).first;

Option<int> parseCharacterLimit(String input) => Option<int>.fromNullable(
  int.tryParse(input.trim()),
).filter((int limit) => limit >= minimumCharacterLimit && limit <= maximumCharacterLimit);

bool isCharacterLimitInput(String input) => input.trim().isEmpty || parseCharacterLimit(input).isSome();

Option<SchoolYear> currentYear(List<SchoolYear> years) => years.fold(
  const None(),
  (Option<SchoolYear> latest, SchoolYear year) => latest.match(
    () => Some(year),
    (SchoolYear latest) => year.id.value.compareTo(latest.id.value) > 0 ? Some(year) : Some(latest),
  ),
);

Option<SchoolYear> yearById(List<SchoolYear> years, SchoolYearId id) =>
    Option<SchoolYear>.fromNullable(years.where((SchoolYear year) => year.id == id).firstOrNull);
