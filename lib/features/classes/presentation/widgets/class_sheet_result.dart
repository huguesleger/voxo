import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';

sealed class ClassSheetResult {
  const ClassSheetResult();
}

final class ClassSheetSaved extends ClassSheetResult {
  const ClassSheetSaved(this.draft);
  final SchoolClassDraft draft;
}

final class ClassSheetDeleted extends ClassSheetResult {
  const ClassSheetDeleted();
}
