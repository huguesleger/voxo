import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/rules/class_rules.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/domain/entities/export_sheet.dart';
import 'package:voxo/features/export/domain/export_repository.dart';
import 'package:voxo/features/export/domain/rules/export_rules.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/rules/school_year_rules.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

part 'package:voxo/features/export/presentation/bloc/export_state.dart';

final class ExportCubit extends SafeCubit<ExportState> {
  ExportCubit({
    required AccountId teacher,
    required SchoolYearId year,
    required Option<ClassId> initialClass,
    SchoolYearRepository? years,
    ClassesRepository? classes,
    StudentsRepository? students,
    AppreciationsRepository? appreciations,
    ExportRepository? export,
    Duration? minimalLoading,
  }) : _teacher = teacher,
       _year = year,
       _initialClass = initialClass,
       _years = years ?? getIt.get<SchoolYearRepository>(),
       _classes = classes ?? getIt.get<ClassesRepository>(),
       _students = students ?? getIt.get<StudentsRepository>(),
       _appreciations = appreciations ?? getIt.get<AppreciationsRepository>(),
       _export = export ?? getIt.get<ExportRepository>(),
       _minimalLoading = minimalLoading ?? VxSkeletonizer.minDuration,
       super(const ExportLoading());

  final AccountId _teacher;
  final SchoolYearId _year;
  final Option<ClassId> _initialClass;
  final SchoolYearRepository _years;
  final ClassesRepository _classes;
  final StudentsRepository _students;
  final AppreciationsRepository _appreciations;
  final ExportRepository _export;
  final Duration _minimalLoading;
  StreamSubscription<Either<AppFailure, List<SchoolYear>>>? _yearSubscription;
  StreamSubscription<Either<AppFailure, List<SchoolClass>>>? _classesSubscription;
  final Map<ClassId, StreamSubscription<Either<AppFailure, (List<Student>, List<Appreciation>)>>> _classSubscriptions =
      <ClassId, StreamSubscription<Either<AppFailure, (List<Student>, List<Appreciation>)>>>{};
  Option<SchoolYear> _currentYear = const None();
  List<SchoolClass> _classList = const <SchoolClass>[];
  Map<ClassId, ClassExportData> _data = const <ClassId, ClassExportData>{};

  void watch() {
    unawaited(_yearSubscription?.cancel());
    _yearSubscription = Stream<void>.fromFuture(
      Future<void>.delayed(_minimalLoading),
    ).asyncExpand((_) => _years.watchYears(_teacher)).listen(_followYears);
  }

  void _followYears(Either<AppFailure, List<SchoolYear>> result) => result.match(
    (AppFailure failure) => emit(ExportFailed(failure)),
    (List<SchoolYear> years) => yearById(years, _year).match(() => emit(const ExportEmpty()), (SchoolYear year) {
      final bool samePeriod = _currentYear.match(
        () => false,
        (SchoolYear current) => current.activePeriod == year.activePeriod,
      );
      _currentYear = Some(year);
      if (!samePeriod) {
        _stopClasses();
        _data = const <ClassId, ClassExportData>{};
        unawaited(_classesSubscription?.cancel());
        _classesSubscription = _classes.watchClasses(_teacher, _year).listen((result) => _followClasses(year, result));
      }
      _publish();
    }),
  );

  void _followClasses(SchoolYear year, Either<AppFailure, List<SchoolClass>> result) => result.match(
    (AppFailure failure) => emit(ExportFailed(failure)),
    (List<SchoolClass> classes) {
      _classList = sortedClasses(classes);
      if (classes.isEmpty) emit(const ExportEmpty());
      for (final SchoolClass schoolClass in _classList) {
        _classSubscriptions.putIfAbsent(
          schoolClass.id,
          () => combineLatestEither(
            _students.watchStudents(_teacher, _year, schoolClass.id),
            _appreciations.watchAppreciations(_teacher, _year, schoolClass.id, year.activePeriod),
          ).listen((result) => _followClass(schoolClass.id, result)),
        );
      }
      _publish();
    },
  );

  void _followClass(ClassId schoolClass, Either<AppFailure, (List<Student>, List<Appreciation>)> result) =>
      result.match((AppFailure failure) => emit(ExportFailed(failure)), ((List<Student>, List<Appreciation>) data) {
        _data = <ClassId, ClassExportData>{
          ..._data,
          schoolClass: (students: data.$1, appreciations: appreciationsByStudent(data.$2)),
        };
        _publish();
      });

  void _publish() => _currentYear.match(() {}, (SchoolYear year) {
    if (_classList.isEmpty || _classList.any((SchoolClass schoolClass) => !_data.containsKey(schoolClass.id))) return;
    emit(switch (state) {
      final ExportReady ready => ready.copyWith(
        year: year,
        classes: _classList,
        data: _data,
        selected: _classList.any((SchoolClass c) => c.id == ready.selected) ? ready.selected : _classList.first.id,
      ),
      ExportLoading() || ExportEmpty() || ExportFailed() => ExportReady(
        year: year,
        classes: _classList,
        data: _data,
        selected: _initialClass
            .filter((ClassId id) => _classList.any((SchoolClass c) => c.id == id))
            .getOrElse(() => _classList.first.id),
        format: ExportFormat.xlsx,
        failure: const None(),
      ),
    });
  });

  void select(ClassId schoolClass) {
    if (state case final ExportReady ready) emit(ready.copyWith(selected: schoolClass, failure: const None()));
  }

  void chooseFormat(ExportFormat format) {
    if (state case final ExportReady ready) emit(ready.copyWith(format: format, failure: const None()));
  }

  Future<void> exportSelected({required ExportHeaders headers, required String title}) => switch (state) {
    final ExportReady ready => _share(
      ready,
      headers,
      title,
      ready.classes.where((SchoolClass c) => c.id == ready.selected).toList(),
    ),
    ExportLoading() || ExportEmpty() || ExportFailed() => Future<void>.value(),
  };

  Future<void> exportAll({required ExportHeaders headers, required String title}) => switch (state) {
    final ExportReady ready => _share(ready, headers, title, ready.classes),
    ExportLoading() || ExportEmpty() || ExportFailed() => Future<void>.value(),
  };

  Future<void> _share(ExportReady ready, ExportHeaders headers, String title, List<SchoolClass> classes) => _export
      .share(
        ExportDocument(
          fileName: exportFileName(title, ready.format),
          format: ready.format,
          headers: headers,
          sheets: uniqueSheetNames(<ExportSheet>[
            for (final SchoolClass schoolClass in classes)
              ExportSheet(
                name: schoolClass.name,
                rows: Option<ClassExportData>.fromNullable(ready.data[schoolClass.id]).match(
                  () => const <ExportRow>[],
                  (ClassExportData data) => exportRows(data.students, data.appreciations),
                ),
              ),
          ]),
        ),
      )
      .match<Option<AppFailure>>(Some.new, (_) => const None())
      .map((Option<AppFailure> failure) {
        if (state case final ExportReady current) emit(current.copyWith(failure: failure));
      })
      .run();

  void _stopClasses() {
    for (final StreamSubscription<Object?> subscription in _classSubscriptions.values) {
      unawaited(subscription.cancel());
    }
    _classSubscriptions.clear();
  }

  @override
  Future<void> close() async {
    _stopClasses();
    await _yearSubscription?.cancel();
    await _classesSubscription?.cancel();
    return super.close();
  }
}
