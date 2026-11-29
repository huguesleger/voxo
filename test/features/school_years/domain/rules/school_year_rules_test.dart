import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/rules/school_year_rules.dart';

void main() {
  test('names the school year from August', () {
    expect(schoolYearLabel(DateTime(2026, 11, 29)), '2026-2027');
    expect(schoolYearLabel(DateTime(2027, 3, 1)), '2026-2027');
    expect(schoolYearLabel(DateTime(2027, 8, 20)), '2027-2028');
  });

  test('lists the periods of each kind', () {
    expect(periodsOf(PeriodKind.trimester), <Period>[Period.t1, Period.t2, Period.t3]);
    expect(periodsOf(PeriodKind.semester), <Period>[Period.s1, Period.s2]);
  });

  test('accepts an empty or reasonable character limit', () {
    expect(parseCharacterLimit(' 400 '), const Some(400));
    expect(parseCharacterLimit('20'), const None());
    expect(isCharacterLimitInput(''), isTrue);
    expect(isCharacterLimitInput('abc'), isFalse);
  });

  test('takes the most recent year as the current one', () {
    SchoolYear year(String id) => SchoolYear(
      id: SchoolYearId(id),
      label: id,
      periodKind: PeriodKind.trimester,
      characterLimit: const None(),
      activePeriod: Period.t1,
    );
    expect(currentYear(const <SchoolYear>[]), const None());
    expect(
      currentYear(<SchoolYear>[year('2025-2026'), year('2026-2027'), year('2024-2025')]).map((y) => y.label),
      const Some('2026-2027'),
    );
  });
}
