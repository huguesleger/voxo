import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/classes/domain/rules/class_rules.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/rules/school_year_rules.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

typedef YearOverviewResult = Either<AppFailure, Option<YearOverview>>;

final class WatchYearOverview {
  WatchYearOverview({
    SchoolYearRepository? years,
    ClassesRepository? classes,
    StudentsRepository? students,
    AppreciationsRepository? appreciations,
  }) : _years = years ?? getIt.get<SchoolYearRepository>(),
       _classes = classes ?? getIt.get<ClassesRepository>(),
       _students = students ?? getIt.get<StudentsRepository>(),
       _appreciations = appreciations ?? getIt.get<AppreciationsRepository>();

  final SchoolYearRepository _years;
  final ClassesRepository _classes;
  final StudentsRepository _students;
  final AppreciationsRepository _appreciations;

  Stream<YearOverviewResult> call(AccountId teacher, Option<SchoolYearId> year) =>
      Stream<YearOverviewResult>.multi((MultiStreamController<YearOverviewResult> controller) {
        final _OverviewFollower follower = _OverviewFollower(this, teacher, year, controller)..start();
        controller.onCancel = follower.cancel;
      });
}

final class _OverviewFollower {
  _OverviewFollower(this._source, this._teacher, this._year, this._controller);

  final WatchYearOverview _source;
  final AccountId _teacher;
  final Option<SchoolYearId> _year;
  final MultiStreamController<YearOverviewResult> _controller;
  StreamSubscription<Either<AppFailure, List<SchoolYear>>>? _yearsSubscription;
  StreamSubscription<Either<AppFailure, List<SchoolClass>>>? _classesSubscription;
  final Map<ClassId, StreamSubscription<Either<AppFailure, (List<Student>, List<Appreciation>)>>> _classSubscriptions =
      <ClassId, StreamSubscription<Either<AppFailure, (List<Student>, List<Appreciation>)>>>{};
  Option<SchoolYear> _current = const None();
  Option<List<SchoolClass>> _classList = const None();
  Map<ClassId, ClassProgress> _progress = const <ClassId, ClassProgress>{};

  void start() => _yearsSubscription = _source._years.watchYears(_teacher).listen(_followYears);

  Option<SchoolYear> _pick(List<SchoolYear> years) =>
      _year.match(() => currentYear(years), (SchoolYearId id) => yearById(years, id));

  void _followYears(Either<AppFailure, List<SchoolYear>> result) => result.match(
    _fail,
    (List<SchoolYear> years) => _pick(years).match(
      () {
        _stopYear();
        _controller.add(right(const None()));
      },
      (SchoolYear year) {
        final bool samePeriod = _current.match(
          () => false,
          (SchoolYear current) => current.id == year.id && current.activePeriod == year.activePeriod,
        );
        if (!samePeriod) {
          _stopYear();
          _classesSubscription = _source._classes
              .watchClasses(_teacher, year.id)
              .listen((Either<AppFailure, List<SchoolClass>> result) => _followClasses(year, result));
        }
        _current = Some(year);
        _publish();
      },
    ),
  );

  void _followClasses(SchoolYear year, Either<AppFailure, List<SchoolClass>> result) => result.match(_fail, (
    List<SchoolClass> classes,
  ) {
    final List<SchoolClass> sorted = sortedClasses(classes);
    final Set<ClassId> ids = sorted.map((SchoolClass schoolClass) => schoolClass.id).toSet();
    for (final ClassId removed in _classSubscriptions.keys.where((ClassId id) => !ids.contains(id)).toList()) {
      unawaited(_classSubscriptions.remove(removed)?.cancel());
    }
    _progress = <ClassId, ClassProgress>{
      for (final MapEntry<ClassId, ClassProgress> entry in _progress.entries)
        if (ids.contains(entry.key)) entry.key: entry.value,
    };
    for (final SchoolClass schoolClass in sorted) {
      _classSubscriptions.putIfAbsent(
        schoolClass.id,
        () =>
            combineLatestEither(
              _source._students.watchStudents(_teacher, year.id, schoolClass.id),
              _source._appreciations.watchAppreciations(_teacher, year.id, schoolClass.id, year.activePeriod),
            ).listen(
              (Either<AppFailure, (List<Student>, List<Appreciation>)> result) => _followClass(schoolClass.id, result),
            ),
      );
    }
    _classList = Some(sorted);
    _publish();
  });

  void _followClass(ClassId schoolClass, Either<AppFailure, (List<Student>, List<Appreciation>)> result) =>
      result.match(_fail, ((List<Student>, List<Appreciation>) data) {
        _progress = <ClassId, ClassProgress>{
          ..._progress,
          schoolClass: (students: data.$1, appreciations: appreciationsByStudent(data.$2)),
        };
        _publish();
      });

  void _publish() => switch ((_current, _classList)) {
    (Some(value: final SchoolYear year), Some(value: final List<SchoolClass> classes))
        when classes.every((SchoolClass schoolClass) => _progress.containsKey(schoolClass.id)) =>
      _controller.add(right(Some(YearOverview(year: year, classes: classes, progress: _progress)))),
    _ => null,
  };

  void _fail(AppFailure failure) => _controller.add(left(failure));

  void _stopYear() {
    unawaited(_classesSubscription?.cancel());
    _classesSubscription = null;
    for (final StreamSubscription<Object?> subscription in _classSubscriptions.values) {
      unawaited(subscription.cancel());
    }
    _classSubscriptions.clear();
    _current = const None();
    _classList = const None();
    _progress = const <ClassId, ClassProgress>{};
  }

  Future<void> cancel() async {
    _stopYear();
    await _yearsSubscription?.cancel();
  }
}
