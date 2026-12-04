import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/appreciations/presentation/bloc/validation_result.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/rules/school_year_rules.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

part 'package:voxo/features/appreciations/presentation/bloc/appreciation_state.dart';

typedef _ClassData = ((Option<SchoolClass>, List<Student>), List<Appreciation>);

final class AppreciationCubit extends SafeCubit<AppreciationState> {
  AppreciationCubit({
    required AccountId teacher,
    required SchoolYearId year,
    required ClassId schoolClass,
    required StudentId student,
    SchoolYearRepository? years,
    ClassesRepository? classes,
    StudentsRepository? students,
    AppreciationsRepository? appreciations,
    Duration? minimalLoading,
    Duration? autosaveDelay,
  }) : _teacher = teacher,
       _year = year,
       _class = schoolClass,
       _firstStudent = student,
       _years = years ?? getIt.get<SchoolYearRepository>(),
       _classes = classes ?? getIt.get<ClassesRepository>(),
       _students = students ?? getIt.get<StudentsRepository>(),
       _appreciations = appreciations ?? getIt.get<AppreciationsRepository>(),
       _minimalLoading = minimalLoading ?? VxSkeletonizer.minDuration,
       _autosaveDelay = autosaveDelay ?? const Duration(seconds: 1),
       super(const AppreciationLoading());

  final AccountId _teacher;
  final SchoolYearId _year;
  final ClassId _class;
  final StudentId _firstStudent;
  final SchoolYearRepository _years;
  final ClassesRepository _classes;
  final StudentsRepository _students;
  final AppreciationsRepository _appreciations;
  final Duration _minimalLoading;
  final Duration _autosaveDelay;
  StreamSubscription<Either<AppFailure, List<SchoolYear>>>? _yearSubscription;
  StreamSubscription<Either<AppFailure, _ClassData>>? _dataSubscription;
  Option<SchoolYear> _currentYear = const None();
  Timer? _autosave;

  void watch() {
    unawaited(_yearSubscription?.cancel());
    _yearSubscription = Stream<void>.fromFuture(
      Future<void>.delayed(_minimalLoading),
    ).asyncExpand((_) => _years.watchYears(_teacher)).listen(_followYears);
  }

  void _followYears(Either<AppFailure, List<SchoolYear>> result) => result.match(
    (AppFailure failure) => emit(AppreciationFailed(failure)),
    (List<SchoolYear> years) =>
        yearById(years, _year).match(() => emit(const AppreciationMissing()), (SchoolYear year) {
          final bool samePeriod = _currentYear.match(
            () => false,
            (SchoolYear current) => current.activePeriod == year.activePeriod,
          );
          _currentYear = Some(year);
          if (state case final AppreciationEditing editing) emit(editing.copyWith(year: year));
          if (!samePeriod) _watchClass(year);
        }),
  );

  void _watchClass(SchoolYear year) {
    unawaited(_dataSubscription?.cancel());
    _dataSubscription =
        combineLatestEither(
          combineLatestEither(
            _classes.watchClass(_teacher, _year, _class),
            _students.watchStudents(_teacher, _year, _class),
          ),
          _appreciations.watchAppreciations(_teacher, _year, _class, year.activePeriod),
        ).listen(
          (Either<AppFailure, _ClassData> result) =>
              emit(result.match(AppreciationFailed.new, (data) => _loaded(year, data))),
        );
  }

  AppreciationState _loaded(SchoolYear year, _ClassData data) {
    final ((Option<SchoolClass> found, List<Student> all), List<Appreciation> list) = data;
    final Map<StudentId, Appreciation> saved = appreciationsByStudent(list);
    final StudentId wanted = switch (state) {
      AppreciationEditing(:final Student current) => current.id,
      AppreciationLoading() || AppreciationMissing() || AppreciationFailed() => _firstStudent,
    };
    final Option<Student> current = Option<Student>.fromNullable(all.where((Student s) => s.id == wanted).firstOrNull);
    return found
        .flatMap((SchoolClass schoolClass) => current.map((Student student) => (schoolClass, student)))
        .match(
          () => const AppreciationMissing(),
          ((SchoolClass, Student) found) => switch (state) {
            final AppreciationEditing editing when editing.current.id == found.$2.id => editing.copyWith(
              year: year,
              schoolClass: found.$1,
              students: presentStudents(all),
              saved: saved,
              current: found.$2,
            ),
            AppreciationEditing() ||
            AppreciationLoading() ||
            AppreciationMissing() ||
            AppreciationFailed() => AppreciationEditing(
              year: year,
              schoolClass: found.$1,
              students: presentStudents(all),
              saved: saved,
              current: found.$2,
              text: Option<Appreciation>.fromNullable(saved[found.$2.id]).match(() => '', (Appreciation a) => a.text),
              writeFailure: const None(),
            ),
          },
        );
  }

  void edit(String text) {
    if (state case final AppreciationEditing editing when editing.text != text) {
      emit(editing.copyWith(text: text));
      _autosave?.cancel();
      _autosave = Timer(_autosaveDelay, () => unawaited(_saveKeepingStatus()));
    }
  }

  Future<void> applyDictation(String dictated, {required bool replace}) {
    if (state case final AppreciationEditing editing when dictated.trim().isNotEmpty) {
      emit(editing.copyWith(text: appendDictation(replace ? '' : editing.text, dictated)));
      return _saveKeepingStatus();
    }
    return Future<void>.value();
  }

  Future<void> keepDraft() => _save(AppreciationStatus.draft);

  Future<ValidationResult> validateAndNext() async {
    final bool wasCompleted = _classCompleted();
    await _save(AppreciationStatus.done);
    final ValidationResult result = switch (state) {
      AppreciationEditing() when !wasCompleted && _classCompleted() => ValidationResult.classCompleted,
      final AppreciationEditing editing => neighbour(
        editing.students,
        editing.current.id,
        1,
      ).match(() => ValidationResult.lastStudent, (_) => ValidationResult.nextStudent),
      AppreciationLoading() || AppreciationMissing() || AppreciationFailed() => ValidationResult.lastStudent,
    };
    if (result == ValidationResult.nextStudent) _goTo(1);
    return result;
  }

  bool _classCompleted() => switch (state) {
    final AppreciationEditing editing => writtenCount(editing.students, editing.saved) == editing.students.length,
    AppreciationLoading() || AppreciationMissing() || AppreciationFailed() => false,
  };

  Future<void> previous() async {
    await _saveKeepingStatus();
    _goTo(-1);
  }

  Future<void> next() async {
    await _saveKeepingStatus();
    _goTo(1);
  }

  void _goTo(int offset) {
    if (state case final AppreciationEditing editing) {
      neighbour(editing.students, editing.current.id, offset).match(
        () {},
        (Student student) => emit(
          editing.copyWith(
            current: student,
            text: Option<Appreciation>.fromNullable(
              editing.saved[student.id],
            ).match(() => '', (Appreciation a) => a.text),
          ),
        ),
      );
    }
  }

  Future<void> _saveKeepingStatus() => switch (state) {
    final AppreciationEditing editing => _save(
      Option<Appreciation>.fromNullable(
        editing.saved[editing.current.id],
      ).match(() => AppreciationStatus.draft, (Appreciation a) => a.status),
    ),
    AppreciationLoading() || AppreciationMissing() || AppreciationFailed() => Future<void>.value(),
  };

  Future<void> _save(AppreciationStatus status) {
    _autosave?.cancel();
    return switch (state) {
      final AppreciationEditing editing => _write(editing, status),
      AppreciationLoading() || AppreciationMissing() || AppreciationFailed() => Future<void>.value(),
    };
  }

  Future<void> _write(AppreciationEditing editing, AppreciationStatus status) {
    final Option<Appreciation> stored = Option<Appreciation>.fromNullable(editing.saved[editing.current.id]);
    final String text = editing.text.trim();
    final bool unchanged = stored.match(
      () => text.isEmpty,
      (Appreciation a) => a.text == text && a.status == status,
    );
    if (unchanged) return Future<void>.value();
    final Appreciation appreciation = Appreciation(
      student: editing.current.id,
      period: editing.year.activePeriod,
      text: text,
      status: status,
    );
    emit(editing.copyWith(saved: <StudentId, Appreciation>{...editing.saved, editing.current.id: appreciation}));
    return _appreciations
        .saveAppreciation(_teacher, _year, _class, appreciation)
        .match<Option<AppFailure>>(Some.new, (_) => const None())
        .map((Option<AppFailure> failure) {
          if (state case final AppreciationEditing current) emit(current.copyWith(writeFailure: failure));
        })
        .run();
  }

  Future<void> updateStudent(StudentDraft draft) =>
      _studentWrite((StudentId student) => _students.updateStudent(_teacher, _year, _class, student, draft));

  Future<void> setArchived({required bool archived}) async {
    await _saveKeepingStatus();
    return _studentWrite(
      (StudentId student) => _students.setArchived(_teacher, _year, _class, student, archived: archived),
    );
  }

  Future<void> deleteStudent() {
    _autosave?.cancel();
    return _studentWrite((StudentId student) => _students.deleteStudent(_teacher, _year, _class, student));
  }

  Future<void> _studentWrite(TaskEither<AppFailure, Unit> Function(StudentId) operation) => switch (state) {
    final AppreciationEditing editing =>
      operation(editing.current.id).match<Option<AppFailure>>(Some.new, (_) => const None()).map((
        Option<AppFailure> failure,
      ) {
        if (state case final AppreciationEditing current) emit(current.copyWith(writeFailure: failure));
      }).run(),
    AppreciationLoading() || AppreciationMissing() || AppreciationFailed() => Future<void>.value(),
  };

  @override
  Future<void> close() async {
    if (_autosave?.isActive ?? false) unawaited(_saveKeepingStatus());
    _autosave?.cancel();
    await _yearSubscription?.cancel();
    await _dataSubscription?.cancel();
    return super.close();
  }
}
