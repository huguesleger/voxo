import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/students/domain/entities/student.dart';

const int maximumAppreciationLength = 3000;

int characterCount(String text) => text.trim().runes.length;

bool isOverLimit(String text, Option<int> limit) =>
    limit.match(() => false, (int limit) => characterCount(text) > limit);

bool _endsSentence(String text) => RegExp(r'[.!?…]$').hasMatch(text);

String _capitalized(String text) => text.isEmpty
    ? text
    : '${String.fromCharCode(text.runes.first).toUpperCase()}${text.substring(String.fromCharCode(text.runes.first).length)}';

String appendDictation(String existing, String dictated) {
  final String before = existing.trimRight();
  final String added = dictated.trim().replaceAll(RegExp(r'\s+'), ' ');
  final String joined = switch ((before.isEmpty, added.isEmpty)) {
    (_, true) => before,
    (true, false) => _capitalized(added),
    (false, false) => '$before ${_endsSentence(before) ? _capitalized(added) : added}',
  };
  return joined.length > maximumAppreciationLength ? joined.substring(0, maximumAppreciationLength) : joined;
}

Map<StudentId, Appreciation> appreciationsByStudent(List<Appreciation> appreciations) => <StudentId, Appreciation>{
  for (final Appreciation appreciation in appreciations) appreciation.student: appreciation,
};

Option<Student> neighbour(List<Student> students, StudentId current, int offset) {
  final int index = students.indexWhere((Student student) => student.id == current);
  final int target = index + offset;
  return index >= 0 && target >= 0 && target < students.length ? Some(students[target]) : const None();
}

int studentPosition(List<Student> students, StudentId current) =>
    students.indexWhere((Student student) => student.id == current) + 1;

bool isWritten(Map<StudentId, Appreciation> saved, StudentId student) =>
    Option<Appreciation>.fromNullable(saved[student]).match(
      () => false,
      (Appreciation appreciation) => appreciation.status == AppreciationStatus.done,
    );

int writtenCount(List<Student> students, Map<StudentId, Appreciation> saved) =>
    students.where((Student student) => isWritten(saved, student.id)).length;

Option<Student> nextToWrite(List<Student> students, Map<StudentId, Appreciation> saved) =>
    Option<Student>.fromNullable(students.where((Student student) => !isWritten(saved, student.id)).firstOrNull);
