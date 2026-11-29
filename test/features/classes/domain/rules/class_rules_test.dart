import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/classes/domain/rules/class_rules.dart';

void main() {
  test('takes the level from the first word of the name', () {
    expect(classLevel('6e A'), '6e');
    expect(classLevel('  Seconde 3'), 'Sec');
    expect(classLevel('CM2'), 'CM2');
  });

  test('builds a draft only with a name', () {
    expect(classDraft('  ', 'Français').isNone(), isTrue);
    expect(classDraft('a' * 41, '').isNone(), isTrue);
    final SchoolClassDraft draft = classDraft(' 4e B ', '  ').getOrElse(() => throw StateError('none'));
    expect(draft.name, '4e B');
    expect(draft.subject, const None());
  });
}
