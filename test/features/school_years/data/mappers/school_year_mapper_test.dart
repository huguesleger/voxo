import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/school_years/data/mappers/school_year_mapper.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/entities/school_year_draft.dart';

void main() {
  test('round trips a draft', () {
    final SchoolYear year = firestoreToSchoolYear(
      '2026-2027',
      schoolYearDraftToFirestore(
        const SchoolYearDraft(label: '2026-2027', periodKind: PeriodKind.semester, characterLimit: None()),
      ),
    ).getOrElse(() => throw StateError('none'));
    expect(year.periodKind, PeriodKind.semester);
    expect(year.activePeriod, Period.s1);
    expect(year.characterLimit, const None());
  });

  test('ignores a document without a known period kind', () {
    expect(firestoreToSchoolYear('x', <String, Object?>{'periodKind': 'quarter'}).isNone(), isTrue);
  });

  test('falls back on the first period when the active one does not match', () {
    final SchoolYear year = firestoreToSchoolYear('x', <String, Object?>{
      'periodKind': 'trimester',
      'activePeriod': 's2',
    }).getOrElse(() => throw StateError('none'));
    expect(year.activePeriod, Period.t1);
  });
}
