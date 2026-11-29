import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/auth/domain/auth_failure.dart';
import 'package:voxo/features/classes/domain/classes_failure.dart';
import 'package:voxo/features/school_years/domain/school_year_failure.dart';

String failureMessage(AppFailure failure) => switch (failure) {
  FirebaseUnavailable() => t.auth.firebaseUnavailable,
  InvalidCredentials() => t.auth.invalidCredentials,
  EmailAlreadyUsed() => t.auth.emailAlreadyUsed,
  WeakPassword() => t.auth.weakPassword,
  InvalidEmail() => t.auth.invalidEmail,
  AuthNetworkFailure() => t.auth.networkFailure,
  SchoolYearUnavailable() => t.schoolYears.unavailable,
  SchoolYearAccessDenied() => t.schoolYears.accessDenied,
  ClassesUnavailable() => t.classes.unavailable,
  ClassesAccessDenied() => t.classes.accessDenied,
  _ => t.failures.unknown,
};
