part of 'package:voxo/features/school_years/presentation/bloc/school_year_cubit.dart';

typedef SchoolYearForm = ({String label, PeriodKind periodKind, String characterLimit});

@immutable
sealed class SchoolYearState {
  const SchoolYearState();
}

final class SchoolYearEditing extends SchoolYearState {
  const SchoolYearEditing(this.form);
  final SchoolYearForm form;
}

final class SchoolYearFailed extends SchoolYearState {
  const SchoolYearFailed(this.form, this.failure);
  final SchoolYearForm form;
  final AppFailure failure;
}

final class SchoolYearSaving extends SchoolYearState {
  const SchoolYearSaving();
}

final class SchoolYearSaved extends SchoolYearState {
  const SchoolYearSaved();
}
