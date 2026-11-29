import 'package:fpdart/fpdart.dart';

extension type const ClassId(String value) {}

final class SchoolClass {
  const SchoolClass({required this.id, required this.name, required this.subject});

  final ClassId id;
  final String name;
  final Option<String> subject;
}
