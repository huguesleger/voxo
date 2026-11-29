import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/classes/domain/rules/class_rules.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/rules/school_year_rules.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';

part 'package:voxo/features/classes/presentation/bloc/classes_state.dart';

final class ClassesCubit extends SafeCubit<ClassesState> {
  ClassesCubit({
    required AccountId teacher,
    SchoolYearRepository? years,
    ClassesRepository? classes,
    Duration? minimalLoading,
  }) : _teacher = teacher,
       _years = years ?? getIt.get<SchoolYearRepository>(),
       _classes = classes ?? getIt.get<ClassesRepository>(),
       _minimalLoading = minimalLoading ?? VxSkeletonizer.minDuration,
       super(const ClassesLoading());

  final AccountId _teacher;
  final SchoolYearRepository _years;
  final ClassesRepository _classes;
  final Duration _minimalLoading;
  StreamSubscription<Either<AppFailure, List<SchoolYear>>>? _yearSubscription;
  StreamSubscription<Either<AppFailure, List<SchoolClass>>>? _classSubscription;
  Option<SchoolYear> _year = const None();

  void watch() {
    unawaited(_yearSubscription?.cancel());
    emit(const ClassesLoading());
    _yearSubscription = Stream<void>.fromFuture(
      Future<void>.delayed(_minimalLoading),
    ).asyncExpand((_) => _years.watchYears(_teacher)).listen(_followYear);
  }

  void _followYear(Either<AppFailure, List<SchoolYear>> result) => result.match(
    (AppFailure failure) => _stop(ClassesFailed(failure)),
    (List<SchoolYear> years) => currentYear(years).match(
      () => _stop(const ClassesWithoutYear()),
      (SchoolYear year) => switch ((_year, state)) {
        (Some(value: final SchoolYear current), final ClassesLoaded loaded) when current.id == year.id => _keep(
          year,
          loaded,
        ),
        _ => _watchClasses(year),
      },
    ),
  );

  void _keep(SchoolYear year, ClassesLoaded loaded) {
    _year = Some(year);
    emit(loaded.copyWith(year: year));
  }

  void _watchClasses(SchoolYear year) {
    unawaited(_classSubscription?.cancel());
    _year = Some(year);
    _classSubscription = _classes
        .watchClasses(_teacher, year.id)
        .listen(
          (Either<AppFailure, List<SchoolClass>> result) => emit(
            result.match<ClassesState>(
              ClassesFailed.new,
              (List<SchoolClass> classes) => switch (state) {
                final ClassesLoaded loaded => loaded.copyWith(year: year, classes: sortedClasses(classes)),
                ClassesLoading() || ClassesWithoutYear() || ClassesFailed() => ClassesLoaded(
                  year: year,
                  classes: sortedClasses(classes),
                  writeFailure: const None(),
                ),
              },
            ),
          ),
        );
  }

  void _stop(ClassesState next) {
    unawaited(_classSubscription?.cancel());
    _classSubscription = null;
    _year = const None();
    emit(next);
  }

  Future<void> createClass(SchoolClassDraft draft) => switch (state) {
    ClassesLoaded(:final SchoolYear year) => _write(_classes.createClass(_teacher, year.id, draft)),
    ClassesLoading() || ClassesWithoutYear() || ClassesFailed() => Future<void>.value(),
  };

  Future<void> selectPeriod(Period period) => switch (state) {
    ClassesLoaded(:final SchoolYear year) when year.activePeriod != period => _write(
      _years.setActivePeriod(_teacher, year.id, period),
    ),
    ClassesLoaded() || ClassesLoading() || ClassesWithoutYear() || ClassesFailed() => Future<void>.value(),
  };

  Future<void> _write(TaskEither<AppFailure, Unit> operation) => operation
      .match<Option<AppFailure>>(Some.new, (_) => const None())
      .map(
        (Option<AppFailure> failure) => switch (state) {
          final ClassesLoaded loaded => emit(loaded.copyWith(writeFailure: failure)),
          ClassesLoading() || ClassesWithoutYear() || ClassesFailed() => null,
        },
      )
      .run();

  @override
  Future<void> close() async {
    await _yearSubscription?.cancel();
    await _classSubscription?.cancel();
    return super.close();
  }
}
