import 'package:fpdart/fpdart.dart';

final class DictationRequest {
  const DictationRequest({
    required this.studentName,
    required this.initials,
    required this.initialText,
    required this.characterLimit,
  });

  final String studentName;
  final String initials;
  final String initialText;
  final Option<int> characterLimit;
}
