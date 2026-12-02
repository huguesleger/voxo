import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';
import 'package:voxo/features/school_years/domain/entities/school_year_draft.dart';
import 'package:voxo/features/school_years/domain/rules/school_year_rules.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';

part 'package:voxo/features/school_years/presentation/bloc/school_year_state.dart';

final class SchoolYearCubit extends SafeCubit<SchoolYearState> {
  SchoolYearCubit({
    required AccountId teacher,
    SchoolYearRepository? repository,
    Duration? minimalLoading,
    DateTime Function()? clock,
  }) : _teacher = teacher,
       _repository = repository ?? getIt.get<SchoolYearRepository>(),
       _minimalLoading = minimalLoading ?? VxLoader.minDuration,
       super(
         SchoolYearEditing((
           label: schoolYearLabel((clock ?? DateTime.now)()),
           periodKind: PeriodKind.trimester,
           characterLimit: '$defaultCharacterLimit',
         )),
       );

  final AccountId _teacher;
  final SchoolYearRepository _repository;
  final Duration _minimalLoading;

  void update({
    Option<String> label = const None(),
    Option<PeriodKind> periodKind = const None(),
    Option<String> characterLimit = const None(),
  }) => switch (state) {
    SchoolYearEditing(:final SchoolYearForm form) || SchoolYearFailed(:final SchoolYearForm form) => emit(
      SchoolYearEditing((
        label: label.getOrElse(() => form.label),
        periodKind: periodKind.getOrElse(() => form.periodKind),
        characterLimit: characterLimit.getOrElse(() => form.characterLimit),
      )),
    ),
    SchoolYearSaving() || SchoolYearSaved() => null,
  };

  bool canSubmit(SchoolYearForm form) => form.label.trim().isNotEmpty && isCharacterLimitInput(form.characterLimit);

  Future<void> submit(SchoolYearForm form) {
    if (state is SchoolYearSaving || !canSubmit(form)) return Future<void>.value();
    emit(const SchoolYearSaving());
    return _repository
        .createYear(
          _teacher,
          SchoolYearDraft(
            label: form.label.trim(),
            periodKind: form.periodKind,
            characterLimit: parseCharacterLimit(form.characterLimit),
          ),
        )
        .withMinimalDelay(_minimalLoading)
        .match<SchoolYearState>(
          (AppFailure failure) => SchoolYearFailed(form, failure),
          (_) => const SchoolYearSaved(),
        )
        .map(emit)
        .run();
  }
}
