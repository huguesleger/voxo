import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/account/domain/account_failure.dart';
import 'package:voxo/features/auth/domain/auth_failure.dart';
import 'package:voxo/features/appreciations/domain/appreciations_failure.dart';
import 'package:voxo/features/classes/domain/classes_failure.dart';
import 'package:voxo/features/dictation/domain/dictation_failure.dart';
import 'package:voxo/features/export/domain/export_failure.dart';
import 'package:voxo/features/roster_import/domain/roster_failure.dart';
import 'package:voxo/features/school_years/domain/school_year_failure.dart';
import 'package:voxo/features/students/domain/students_failure.dart';

String failureMessage(AppFailure failure) => switch (failure) {
  FirebaseUnavailable() => t.auth.firebaseUnavailable,
  InvalidCredentials() => t.auth.invalidCredentials,
  EmailAlreadyUsed() => t.auth.emailAlreadyUsed,
  WeakPassword() => t.auth.weakPassword,
  InvalidEmail() => t.auth.invalidEmail,
  AuthNetworkFailure() => t.auth.networkFailure,
  TooManyAttempts() => t.auth.tooManyAttempts,
  AccountDataDeletionFailure() => t.account.deletionFailure,
  SchoolYearUnavailable() => t.schoolYears.unavailable,
  SchoolYearAccessDenied() => t.schoolYears.accessDenied,
  ClassesUnavailable() => t.classes.unavailable,
  ClassesAccessDenied() => t.classes.accessDenied,
  StudentsUnavailable() => t.students.unavailable,
  StudentsAccessDenied() => t.students.accessDenied,
  RosterUnsupportedFormat() => t.rosterImport.unsupportedFormat,
  RosterUnreadable() => t.rosterImport.unreadable,
  RosterEmpty() => t.rosterImport.empty,
  RosterNameColumnMissing() => t.rosterImport.nameColumnMissing,
  SpeechPermissionDenied() => t.dictation.permissionDenied,
  SpeechUnavailable() => t.dictation.unavailable,
  SpeechInterrupted() => t.dictation.interrupted,
  SpeechOnDeviceUnavailable() => t.dictation.onDeviceUnavailable,
  AppreciationsUnavailable() => t.appreciations.unavailable,
  AppreciationsAccessDenied() => t.appreciations.accessDenied,
  ExportShareFailure() => t.export.shareFailure,
  ExportBuildFailure() => t.export.buildFailure,
  ExportSaveFailure() => t.export.saveFailure,
  _ => t.failures.unknown,
};
