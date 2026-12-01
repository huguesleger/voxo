import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/classes/domain/entities/class_status.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';

typedef WritingCount = ({int written, int total});

typedef ResumePoint = ({SchoolClass schoolClass, Student student});

const ClassProgress emptyProgress = (students: <Student>[], appreciations: <StudentId, Appreciation>{});

ClassProgress progressOf(YearOverview overview, ClassId schoolClass) =>
    Option<ClassProgress>.fromNullable(overview.progress[schoolClass]).getOrElse(() => emptyProgress);

WritingCount classCount(ClassProgress progress) {
  final List<Student> present = presentStudents(progress.students);
  return (written: writtenCount(present, progress.appreciations), total: present.length);
}

WritingCount yearCount(YearOverview overview) => overview.classes
    .map((SchoolClass schoolClass) => classCount(progressOf(overview, schoolClass.id)))
    .fold((written: 0, total: 0), (WritingCount sum, WritingCount count) {
      return (written: sum.written + count.written, total: sum.total + count.total);
    });

ClassStatus classStatus(WritingCount count) => switch (count) {
  (written: _, total: 0) => ClassStatus.empty,
  (written: 0, total: _) => ClassStatus.notStarted,
  (written: final int written, total: final int total) when written >= total => ClassStatus.done,
  _ => ClassStatus.inProgress,
};

double writingRatio(WritingCount count) => count.total == 0 ? 0 : count.written / count.total;

DateTime _recency(Appreciation appreciation) => appreciation.updatedAt.getOrElse(() => DateTime(9999));

Option<(SchoolClass, Appreciation)> _latestEdit(YearOverview overview) =>
    <(SchoolClass, Appreciation)>[
      for (final SchoolClass schoolClass in overview.classes)
        for (final Student student in presentStudents(progressOf(overview, schoolClass.id).students))
          ...Option<Appreciation>.fromNullable(
            progressOf(overview, schoolClass.id).appreciations[student.id],
          ).match(
            () => const <(SchoolClass, Appreciation)>[],
            (Appreciation appreciation) => <(SchoolClass, Appreciation)>[(schoolClass, appreciation)],
          ),
    ].fold(
      const None(),
      (Option<(SchoolClass, Appreciation)> latest, (SchoolClass, Appreciation) edit) => latest.match(
        () => Some(edit),
        ((SchoolClass, Appreciation) current) => _recency(edit.$2).isAfter(_recency(current.$2)) ? Some(edit) : latest,
      ),
    );

Option<ResumePoint> _nextIn(YearOverview overview, SchoolClass schoolClass) {
  final ClassProgress progress = progressOf(overview, schoolClass.id);
  return nextToWrite(
    presentStudents(progress.students),
    progress.appreciations,
  ).map((Student student) => (schoolClass: schoolClass, student: student));
}

Option<ResumePoint> _resumeAfter(YearOverview overview, SchoolClass schoolClass, Appreciation appreciation) =>
    appreciation.status == AppreciationStatus.draft
    ? Option<Student>.fromNullable(
        progressOf(
          overview,
          schoolClass.id,
        ).students.where((Student student) => student.id == appreciation.student).firstOrNull,
      ).map((Student student) => (schoolClass: schoolClass, student: student))
    : _nextIn(overview, schoolClass);

Option<ResumePoint> _firstToWrite(YearOverview overview) => Option<ResumePoint>.fromNullable(
  overview.classes
      .map((SchoolClass schoolClass) => _nextIn(overview, schoolClass).toNullable())
      .whereType<ResumePoint>()
      .firstOrNull,
);

Option<ResumePoint> resumePoint(YearOverview overview) => _latestEdit(overview)
    .flatMap(((SchoolClass, Appreciation) edit) => _resumeAfter(overview, edit.$1, edit.$2))
    .alt(() => _firstToWrite(overview));
