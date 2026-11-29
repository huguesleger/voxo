import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/entities/school_year_draft.dart';
import 'package:voxo/features/school_years/domain/rules/school_year_rules.dart';

typedef SchoolYearData = Map<String, Object?>;

Option<SchoolYear> firestoreToSchoolYear(String id, SchoolYearData data) {
  final Option<PeriodKind> kind = Option<String>.fromNullable(
    data['periodKind'] as String?,
  ).flatMap((String name) => Option<PeriodKind>.fromNullable(PeriodKind.values.asNameMap()[name]));
  return kind.map(
    (PeriodKind kind) => SchoolYear(
      id: SchoolYearId(id),
      label: Option<String>.fromNullable(data['label'] as String?).getOrElse(() => id),
      periodKind: kind,
      characterLimit: Option<int>.fromNullable(data['characterLimit'] as int?),
      activePeriod: Option<String>.fromNullable(data['activePeriod'] as String?)
          .flatMap((String name) => Option<Period>.fromNullable(Period.values.asNameMap()[name]))
          .filter((Period period) => period.kind == kind)
          .getOrElse(() => firstPeriodOf(kind)),
    ),
  );
}

SchoolYearData schoolYearDraftToFirestore(SchoolYearDraft draft) => <String, Object?>{
  'label': draft.label,
  'periodKind': draft.periodKind.name,
  'characterLimit': draft.characterLimit.toNullable(),
  'activePeriod': firstPeriodOf(draft.periodKind).name,
};
