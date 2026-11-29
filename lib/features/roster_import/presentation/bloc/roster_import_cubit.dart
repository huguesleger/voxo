import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_table.dart';
import 'package:voxo/features/roster_import/domain/roster_repository.dart';
import 'package:voxo/features/roster_import/domain/rules/roster_rules.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

part 'package:voxo/features/roster_import/presentation/bloc/roster_import_state.dart';

final class RosterImportCubit extends SafeCubit<RosterImportState> {
  RosterImportCubit({
    required AccountId teacher,
    required SchoolYearId year,
    required ClassId schoolClass,
    RosterRepository? roster,
    StudentsRepository? students,
    Duration? minimalLoading,
  }) : _teacher = teacher,
       _year = year,
       _class = schoolClass,
       _roster = roster ?? getIt.get<RosterRepository>(),
       _students = students ?? getIt.get<StudentsRepository>(),
       _minimalLoading = minimalLoading ?? VxLoader.minDuration,
       super(const RosterChoosing(None()));

  final AccountId _teacher;
  final SchoolYearId _year;
  final ClassId _class;
  final RosterRepository _roster;
  final StudentsRepository _students;
  final Duration _minimalLoading;
  StreamSubscription<Either<AppFailure, List<Student>>>? _subscription;
  List<Student> _existing = const <Student>[];

  void watchExisting() {
    unawaited(_subscription?.cancel());
    _subscription = _students
        .watchStudents(_teacher, _year, _class)
        .listen(
          (Either<AppFailure, List<Student>> result) => result.match((_) {}, (List<Student> students) {
            _existing = students;
            if (state case final RosterPreview preview) emit(preview.copyWith(existing: students));
          }),
        );
  }

  Future<void> pickFile() {
    emit(const RosterReading());
    return _roster
        .pickRoster()
        .flatMap(
          (Option<RosterTable> table) => TaskEither<AppFailure, Option<List<StudentDraft>>>.fromEither(
            table.match(
              () => right(const None()),
              (RosterTable table) => pronoteDrafts(normalizedTable(table.rows)).map(Some.new),
            ),
          ),
        )
        .match<RosterImportState>(
          (AppFailure failure) => RosterChoosing(Some(failure)),
          (Option<List<StudentDraft>> drafts) => drafts.match(
            () => const RosterChoosing(None()),
            (List<StudentDraft> drafts) => RosterPreview(drafts: drafts, existing: _existing, failure: const None()),
          ),
        )
        .map(emit)
        .run();
  }

  void restart() => emit(const RosterChoosing(None()));

  Future<void> confirm() => switch (state) {
    final RosterPreview preview => _save(preview, newDrafts(rosterCandidates(preview.drafts, preview.existing))),
    RosterChoosing() || RosterReading() || RosterSaving() || RosterImported() => Future<void>.value(),
  };

  Future<void> _save(RosterPreview preview, List<StudentDraft> drafts) {
    if (drafts.isEmpty) return Future<void>.value();
    emit(const RosterSaving());
    return _students
        .addStudents(_teacher, _year, _class, drafts)
        .withMinimalDelay(_minimalLoading)
        .match<RosterImportState>(
          (AppFailure failure) => preview.copyWith(failure: Some(failure)),
          (_) => RosterImported(drafts.length),
        )
        .map(emit)
        .run();
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
