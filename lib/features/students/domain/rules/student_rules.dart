import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';

const int maximumNameLength = 80;
const int maximumAccommodations = 10;
const int maximumAccommodationLength = 200;

const Map<String, String> _plainLetters = <String, String>{
  'à': 'a',
  'â': 'a',
  'ä': 'a',
  'á': 'a',
  'ã': 'a',
  'å': 'a',
  'ç': 'c',
  'é': 'e',
  'è': 'e',
  'ê': 'e',
  'ë': 'e',
  'î': 'i',
  'ï': 'i',
  'í': 'i',
  'ì': 'i',
  'ô': 'o',
  'ö': 'o',
  'ó': 'o',
  'ò': 'o',
  'õ': 'o',
  'ù': 'u',
  'û': 'u',
  'ü': 'u',
  'ú': 'u',
  'ÿ': 'y',
  'ñ': 'n',
  'œ': 'oe',
  'æ': 'ae',
};

String foldName(String value) =>
    value.toLowerCase().split('').map((String letter) => _plainLetters[letter] ?? letter).join().trim();

int compareStudents(Student a, Student b) {
  final int byLastName = foldName(a.lastName).compareTo(foldName(b.lastName));
  return byLastName != 0 ? byLastName : foldName(a.firstName).compareTo(foldName(b.firstName));
}

List<Student> sortedStudents(Iterable<Student> students) => <Student>[...students]..sort(compareStudents);

List<Student> presentStudents(Iterable<Student> students) =>
    sortedStudents(students.where((Student student) => !student.archived));

List<Student> departedStudents(Iterable<Student> students) =>
    sortedStudents(students.where((Student student) => student.archived));

bool matchesQuery(Student student, String query) {
  final String folded = foldName(query);
  return folded.isEmpty ||
      foldName('${student.firstName} ${student.lastName}').contains(folded) ||
      foldName('${student.lastName} ${student.firstName}').contains(folded);
}

String nameInitials(String firstName, String lastName) => <String>[firstName, lastName]
    .map((String part) => part.trim())
    .where((String part) => part.isNotEmpty)
    .map((String part) => String.fromCharCode(part.runes.first).toUpperCase())
    .join();

String fullName(String firstName, String lastName) =>
    <String>[firstName.trim(), lastName.trim()].where((String part) => part.isNotEmpty).join(' ');

String studentInitials(Student student) => nameInitials(student.firstName, student.lastName);

String studentFullName(Student student) => fullName(student.firstName, student.lastName);

List<String> _splitOutsideParentheses(String raw) {
  final List<String> parts = <String>[''];
  int depth = 0;
  for (final String letter in raw.split('')) {
    depth += switch (letter) {
      '(' => 1,
      ')' => depth > 0 ? -1 : 0,
      _ => 0,
    };
    if (letter == ',' && depth == 0) {
      parts.add('');
    } else {
      parts.last += letter;
    }
  }
  return parts;
}

List<String> parseAccommodations(String raw) {
  final List<String> items = _splitOutsideParentheses(raw)
      .map((String item) => item.trim().replaceAll(RegExp(r'\s+'), ' '))
      .where((String item) => item.isNotEmpty)
      .map(
        (String item) =>
            item.length > maximumAccommodationLength ? item.substring(0, maximumAccommodationLength) : item,
      )
      .toList();
  final List<String> kept = <String>[
    for (final (int index, String item) in items.indexed)
      if (!items.indexed.any(
        ((int, String) other) =>
            other.$1 != index &&
            foldName(other.$2).startsWith(foldName(item)) &&
            (other.$2.length > item.length || other.$1 < index),
      ))
        item,
  ];
  return kept.take(maximumAccommodations).toList();
}

String accommodationCode(String accommodation) => accommodation.trim().split(RegExp(r'[\s(]+')).first.toUpperCase();

List<String> accommodationCodes(List<String> accommodations) =>
    accommodations.map(accommodationCode).where((String code) => code.isNotEmpty).toSet().toList();

Option<StudentDraft> studentDraft(
  String lastName,
  String firstName, {
  List<String> accommodations = const <String>[],
}) => Option<String>.of(lastName.trim())
    .filter((String lastName) => lastName.isNotEmpty && lastName.length <= maximumNameLength)
    .flatMap(
      (String lastName) => Option<String>.of(firstName.trim())
          .filter((String firstName) => firstName.length <= maximumNameLength)
          .map(
            (String firstName) =>
                StudentDraft(lastName: lastName, firstName: firstName, accommodations: accommodations),
          ),
    );
