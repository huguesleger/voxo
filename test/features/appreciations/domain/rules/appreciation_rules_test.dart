import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/students/domain/entities/student.dart';

import '../../../students/students_fixtures.dart';

void main() {
  test('joins a dictation to the existing text', () {
    expect(appendDictation('', 'léa a fourni un travail sérieux'), 'Léa a fourni un travail sérieux');
    expect(appendDictation('Bon trimestre.', 'continuez ainsi'), 'Bon trimestre. Continuez ainsi');
    expect(appendDictation('Bon trimestre', 'avec des efforts'), 'Bon trimestre avec des efforts');
    expect(appendDictation('Bon trimestre. ', '   '), 'Bon trimestre.');
    expect(appendDictation('', '  élève   sérieuse  '), 'Élève sérieuse');
  });

  test('counts characters against the ENT limit', () {
    expect(characterCount('  Très bien.  '), 10);
    expect(isOverLimit('a' * 401, const Some(400)), isTrue);
    expect(isOverLimit('a' * 400, const Some(400)), isFalse);
    expect(isOverLimit('a' * 5000, const None()), isFalse);
  });

  test('finds the neighbours and the position of a student', () {
    final List<Student> students = <Student>[
      student('Inès', 'Benali'),
      student('Léa', 'Martin'),
      student('Hugo', 'Moreau'),
    ];
    expect(neighbour(students, students[1].id, 1), Some(students[2]));
    expect(neighbour(students, students[2].id, 1), const None());
    expect(neighbour(students, students[0].id, -1), const None());
    expect(studentPosition(students, students[2].id), 3);
  });
}
