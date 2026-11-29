import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

const AccountId teacher = AccountId('claire');

SchoolYear schoolYear({String id = '2026-2027', Period activePeriod = Period.t1}) => SchoolYear(
  id: SchoolYearId(id),
  label: id,
  periodKind: PeriodKind.trimester,
  characterLimit: const Some(400),
  activePeriod: activePeriod,
);

SchoolClass schoolClass(String name) => SchoolClass(id: ClassId(name), name: name, subject: const Some('Français'));
