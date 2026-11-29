import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';

const int maximumNameLength = 80;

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

String studentInitials(Student student) => <String>[student.firstName, student.lastName]
    .map((String part) => part.trim())
    .where((String part) => part.isNotEmpty)
    .map((String part) => String.fromCharCode(part.runes.first).toUpperCase())
    .join();

String studentFullName(Student student) =>
    <String>[student.firstName.trim(), student.lastName.trim()].where((String part) => part.isNotEmpty).join(' ');

Option<StudentDraft> studentDraft(String lastName, String firstName) => Option<String>.of(lastName.trim())
    .filter((String lastName) => lastName.isNotEmpty && lastName.length <= maximumNameLength)
    .flatMap(
      (String lastName) => Option<String>.of(firstName.trim())
          .filter((String firstName) => firstName.length <= maximumNameLength)
          .map((String firstName) => StudentDraft(lastName: lastName, firstName: firstName)),
    );
