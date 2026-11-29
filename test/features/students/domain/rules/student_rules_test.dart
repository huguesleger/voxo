import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';

import '../../students_fixtures.dart';

void main() {
  test('sorts by last name then first name, ignoring accents and case', () {
    final List<Student> sorted = sortedStudents(<Student>[
      student('Zoé', 'MARTIN'),
      student('Léa', 'martin'),
      student('Inès', 'Émery'),
      student('Lucas', 'Bernard'),
    ]);
    expect(sorted.map(studentFullName), <String>['Lucas Bernard', 'Inès Émery', 'Léa martin', 'Zoé MARTIN']);
  });

  test('separates present and departed students', () {
    final List<Student> students = <Student>[student('Léa', 'Martin'), student('Hugo', 'Moreau', archived: true)];
    expect(presentStudents(students).map(studentFullName), <String>['Léa Martin']);
    expect(departedStudents(students).map(studentFullName), <String>['Hugo Moreau']);
  });

  test('finds a student by first or last name without accents', () {
    final Student lea = student('Léa', 'Martin');
    expect(matchesQuery(lea, 'lea'), isTrue);
    expect(matchesQuery(lea, 'martin l'), isTrue);
    expect(matchesQuery(lea, 'léa mar'), isTrue);
    expect(matchesQuery(lea, 'hugo'), isFalse);
    expect(matchesQuery(lea, '  '), isTrue);
  });

  test('builds initials and drafts', () {
    expect(studentInitials(student('élise', 'Dupont')), 'ÉD');
    expect(studentInitials(student('', 'Dupont')), 'D');
    expect(studentDraft('  ', 'Léa').isNone(), isTrue);
    final StudentDraft draft = studentDraft(' Martin ', ' Léa ').getOrElse(() => throw StateError('none'));
    expect((draft.lastName, draft.firstName), ('Martin', 'Léa'));
  });
}
