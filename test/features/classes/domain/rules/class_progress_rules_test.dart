import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/classes/domain/entities/class_status.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/classes/domain/rules/class_progress_rules.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/students/domain/entities/student.dart';

import '../../../students/students_fixtures.dart';
import '../../classes_fixtures.dart';

void main() {
  final SchoolClass fourthB = schoolClass('4e B');
  final SchoolClass sixthA = schoolClass('6e A');
  final Student lea = student('Léa', 'Martin');
  final Student hugo = student('Hugo', 'Moreau');
  final Student ines = student('Inès', 'Benali');
  final Student zoe = student('Zoé', 'Roux', archived: true);

  Appreciation edit(Student student, AppreciationStatus status, {Option<DateTime> at = const None()}) =>
      Appreciation(student: student.id, period: Period.t1, text: 'Texte', status: status, updatedAt: at);

  YearOverview overview(Map<ClassId, ClassProgress> progress) =>
      YearOverview(year: schoolYear(), classes: <SchoolClass>[fourthB, sixthA], progress: progress);

  ClassProgress progress(List<Student> students, List<Appreciation> appreciations) => (
    students: students,
    appreciations: <StudentId, Appreciation>{for (final Appreciation a in appreciations) a.student: a},
  );

  test('counts the written appreciations of the present students', () {
    final YearOverview year = overview(<ClassId, ClassProgress>{
      fourthB.id: progress(<Student>[lea, hugo, zoe], <Appreciation>[edit(lea, AppreciationStatus.done)]),
      sixthA.id: progress(<Student>[ines], <Appreciation>[edit(ines, AppreciationStatus.draft)]),
    });
    expect(yearCount(year), (written: 1, total: 3));
    expect(classCount(progressOf(year, fourthB.id)), (written: 1, total: 2));
  });

  test('gives the status of a class', () {
    expect(classStatus((written: 0, total: 0)), ClassStatus.notStarted);
    expect(classStatus((written: 0, total: 3)), ClassStatus.notStarted);
    expect(classStatus((written: 1, total: 3)), ClassStatus.inProgress);
    expect(classStatus((written: 3, total: 3)), ClassStatus.done);
  });

  test('resumes the draft edited last', () {
    final YearOverview year = overview(<ClassId, ClassProgress>{
      fourthB.id: progress(
        <Student>[lea, hugo],
        <Appreciation>[
          edit(hugo, AppreciationStatus.draft, at: Some(DateTime(2026, 11, 30))),
        ],
      ),
      sixthA.id: progress(
        <Student>[ines],
        <Appreciation>[
          edit(ines, AppreciationStatus.draft, at: Some(DateTime(2026, 11, 29))),
        ],
      ),
    });
    expect(resumePoint(year), Some((schoolClass: fourthB, student: hugo)));
  });

  test('resumes after the last validated appreciation, a pending write being the latest', () {
    final YearOverview year = overview(<ClassId, ClassProgress>{
      fourthB.id: progress(
        <Student>[lea, hugo],
        <Appreciation>[
          edit(lea, AppreciationStatus.done, at: Some(DateTime(2026, 11, 30))),
        ],
      ),
      sixthA.id: progress(<Student>[ines], <Appreciation>[edit(ines, AppreciationStatus.draft)]),
    });
    expect(resumePoint(year), Some((schoolClass: sixthA, student: ines)));
  });

  test('starts with the first student to write when nothing is written yet', () {
    final YearOverview year = overview(<ClassId, ClassProgress>{
      fourthB.id: progress(const <Student>[], const <Appreciation>[]),
      sixthA.id: progress(<Student>[ines], const <Appreciation>[]),
    });
    expect(resumePoint(year), Some((schoolClass: sixthA, student: ines)));
  });

  test('offers nothing when every appreciation is written', () {
    final YearOverview year = overview(<ClassId, ClassProgress>{
      fourthB.id: progress(<Student>[lea], <Appreciation>[edit(lea, AppreciationStatus.done)]),
      sixthA.id: progress(<Student>[ines], <Appreciation>[edit(ines, AppreciationStatus.done)]),
    });
    expect(resumePoint(year), const None());
  });
}
