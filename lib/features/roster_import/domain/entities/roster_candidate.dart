import 'package:voxo/features/students/domain/entities/student_draft.dart';

final class RosterCandidate {
  const RosterCandidate({required this.draft, required this.duplicate});

  final StudentDraft draft;
  final bool duplicate;
}
