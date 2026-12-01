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
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/classes/domain/use_cases/watch_year_overview.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';

part 'package:voxo/features/classes/presentation/bloc/classes_state.dart';

final class ClassesCubit extends SafeCubit<ClassesState> {
  ClassesCubit({
    required AccountId teacher,
    WatchYearOverview? overview,
    SchoolYearRepository? years,
    ClassesRepository? classes,
    Duration? minimalLoading,
  }) : _teacher = teacher,
       _overview = overview ?? WatchYearOverview(),
       _years = years ?? getIt.get<SchoolYearRepository>(),
       _classes = classes ?? getIt.get<ClassesRepository>(),
       _minimalLoading = minimalLoading ?? VxSkeletonizer.minDuration,
       super(const ClassesLoading());

  final AccountId _teacher;
  final WatchYearOverview _overview;
  final SchoolYearRepository _years;
  final ClassesRepository _classes;
  final Duration _minimalLoading;
  StreamSubscription<YearOverviewResult>? _subscription;

  void watch() {
    unawaited(_subscription?.cancel());
    emit(const ClassesLoading());
    _subscription = Stream<void>.fromFuture(
      Future<void>.delayed(_minimalLoading),
    ).asyncExpand((_) => _overview(_teacher, const None())).listen(_follow);
  }

  void _follow(YearOverviewResult result) => emit(
    result.match<ClassesState>(
      ClassesFailed.new,
      (Option<YearOverview> overview) => overview.match<ClassesState>(
        () => const ClassesWithoutYear(),
        (YearOverview overview) => switch (state) {
          final ClassesLoaded loaded => loaded.copyWith(overview: overview),
          ClassesLoading() || ClassesWithoutYear() || ClassesFailed() => ClassesLoaded(
            overview: overview,
            writeFailure: const None(),
          ),
        },
      ),
    ),
  );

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
    await _subscription?.cancel();
    return super.close();
  }
}
