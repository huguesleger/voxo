extension type const StudentId(String value) {}

final class Student {
  const Student({
    required this.id,
    required this.lastName,
    required this.firstName,
    required this.archived,
    this.accommodations = const <String>[],
  });

  final StudentId id;
  final String lastName;
  final String firstName;
  final bool archived;
  final List<String> accommodations;
}
