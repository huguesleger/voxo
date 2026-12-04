import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/classes/domain/use_cases/watch_year_overview.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/domain/entities/export_file.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/domain/entities/export_sheet.dart';
import 'package:voxo/features/export/domain/export_repository.dart';
import 'package:voxo/features/export/domain/rules/export_rules.dart';
import 'package:voxo/features/export/presentation/exported_file.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

part 'package:voxo/features/export/presentation/bloc/export_state.dart';

final class ExportCubit extends SafeCubit<ExportState> {
  ExportCubit({
    required AccountId teacher,
    required Option<SchoolYearId> year,
    required Option<ClassId> initialClass,
    WatchYearOverview? overview,
    ExportRepository? export,
    Duration? minimalLoading,
  }) : _teacher = teacher,
       _year = year,
       _initialClass = initialClass,
       _overview = overview ?? WatchYearOverview(),
       _export = export ?? getIt.get<ExportRepository>(),
       _minimalLoading = minimalLoading ?? VxSkeletonizer.minDuration,
       super(const ExportLoading());

  final AccountId _teacher;
  final Option<SchoolYearId> _year;
  final Option<ClassId> _initialClass;
  final WatchYearOverview _overview;
  final ExportRepository _export;
  final Duration _minimalLoading;
  StreamSubscription<YearOverviewResult>? _subscription;

  void watch() {
    unawaited(_subscription?.cancel());
    _subscription = Stream<void>.fromFuture(
      Future<void>.delayed(_minimalLoading),
    ).asyncExpand((_) => _overview(_teacher, _year)).listen(_follow);
  }

  void _follow(YearOverviewResult result) => emit(
    result.match<ExportState>(
      ExportFailed.new,
      (Option<YearOverview> overview) => overview
          .filter((YearOverview overview) => overview.classes.isNotEmpty)
          .match<ExportState>(() => const ExportEmpty(), _ready),
    ),
  );

  ExportState _ready(YearOverview overview) => switch (state) {
    final ExportReady ready => ready.copyWith(
      year: overview.year,
      classes: overview.classes,
      data: overview.progress,
      selected: defaultExportClass(overview.classes, overview.progress, Some(ready.selected)),
    ),
    ExportLoading() || ExportEmpty() || ExportFailed() => ExportReady(
      year: overview.year,
      classes: overview.classes,
      data: overview.progress,
      selected: defaultExportClass(overview.classes, overview.progress, _initialClass),
      format: ExportFormat.xlsx,
      failure: const None(),
    ),
  };

  void select(ClassId schoolClass) {
    if (state case final ExportReady ready) emit(ready.copyWith(selected: schoolClass, failure: const None()));
  }

  void chooseFormat(ExportFormat format) {
    if (state case final ExportReady ready) emit(ready.copyWith(format: format, failure: const None()));
  }

  Future<Option<ExportedFile>> exportSelected({required ExportHeaders headers, required String title}) =>
      switch (state) {
        final ExportReady ready => _build(
          ready,
          headers,
          title,
          ready.classes.where((SchoolClass c) => c.id == ready.selected).toList(),
          Option<SchoolClass>.fromNullable(
            ready.classes.where((SchoolClass c) => c.id == ready.selected).firstOrNull,
          ).map((SchoolClass c) => c.name),
        ),
        ExportLoading() || ExportEmpty() || ExportFailed() => Future<Option<ExportedFile>>.value(const None()),
      };

  Future<Option<ExportedFile>> exportAll({required ExportHeaders headers, required String title}) => switch (state) {
    final ExportReady ready => _build(ready, headers, title, ready.classes, const None()),
    ExportLoading() || ExportEmpty() || ExportFailed() => Future<Option<ExportedFile>>.value(const None()),
  };

  Future<Option<ExportedFile>> _build(
    ExportReady ready,
    ExportHeaders headers,
    String title,
    List<SchoolClass> classes,
    Option<String> className,
  ) {
    final List<ExportSheet> sheets = uniqueSheetNames(<ExportSheet>[
      for (final SchoolClass schoolClass in classes)
        ExportSheet(
          name: schoolClass.name,
          rows: Option<ClassProgress>.fromNullable(ready.data[schoolClass.id]).match(
            () => const <ExportRow>[],
            (ClassProgress data) => exportRows(data.students, data.appreciations),
          ),
        ),
    ]);
    final List<ExportRow> rows = <ExportRow>[for (final ExportSheet sheet in sheets) ...sheet.rows];
    return _export
        .build(
          ExportDocument(
            fileName: exportFileName(title, ready.format),
            format: ready.format,
            headers: headers,
            sheets: sheets,
          ),
        )
        .map(
          (ExportFile file) => ExportedFile(
            file: file,
            className: className,
            students: rows.length,
            appreciations: writtenRows(rows),
            format: ready.format,
          ),
        )
        .match<Option<ExportedFile>>(
          (AppFailure failure) {
            _showFailure(Some(failure));
            return const None();
          },
          (ExportedFile exported) {
            _showFailure(const None());
            return Some(exported);
          },
        )
        .run();
  }

  void _showFailure(Option<AppFailure> failure) {
    if (state case final ExportReady current) emit(current.copyWith(failure: failure));
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
