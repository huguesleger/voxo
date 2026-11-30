import 'package:fpdart/fpdart.dart';

final class DictationRequest {
  const DictationRequest({
    required this.studentName,
    required this.initials,
    required this.caption,
    required this.position,
    required this.characterLimit,
  });

  final String studentName;
  final String initials;
  final String caption;
  final String position;
  final Option<int> characterLimit;
}
