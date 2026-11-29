import 'package:fpdart/fpdart.dart';

final class SchoolClassDraft {
  const SchoolClassDraft({required this.name, required this.subject});

  final String name;
  final Option<String> subject;
}
