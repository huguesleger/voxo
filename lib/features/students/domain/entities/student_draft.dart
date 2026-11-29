final class StudentDraft {
  const StudentDraft({required this.lastName, required this.firstName, this.accommodations = const <String>[]});

  final String lastName;
  final String firstName;
  final List<String> accommodations;
}
