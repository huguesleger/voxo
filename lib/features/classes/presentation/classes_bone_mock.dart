import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

final YearOverview classesBoneMock = YearOverview(
  year: const SchoolYear(
    id: SchoolYearId(''),
    label: '',
    periodKind: PeriodKind.trimester,
    characterLimit: None(),
    activePeriod: Period.t1,
  ),
  classes: <SchoolClass>[
    for (int index = 0; index < 4; index++)
      SchoolClass(id: ClassId('bone-$index'), name: t.classes.boneName, subject: Some(t.classes.subjectHint)),
  ],
  progress: const <ClassId, ClassProgress>{},
);
