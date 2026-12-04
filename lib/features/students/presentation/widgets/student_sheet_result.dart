import 'package:voxo/features/students/domain/entities/student_draft.dart';

sealed class StudentSheetResult {
  const StudentSheetResult();
}

final class StudentSheetSaved extends StudentSheetResult {
  const StudentSheetSaved(this.draft);
  final StudentDraft draft;
}

final class StudentSheetArchived extends StudentSheetResult {
  const StudentSheetArchived();
}

final class StudentSheetRestored extends StudentSheetResult {
  const StudentSheetRestored();
}

final class StudentSheetDeleted extends StudentSheetResult {
  const StudentSheetDeleted();
}
