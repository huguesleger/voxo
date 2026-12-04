import 'dart:developer';

import 'package:fpdart/fpdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/onboarding/domain/onboarding_failure.dart';

const String _completedKey = 'onboardingCompleted';

final class PreferencesOnboardingDataSource {
  const PreferencesOnboardingDataSource(this._preferences);

  final SharedPreferencesWithCache _preferences;

  bool readCompleted() => _preferences.getBool(_completedKey) ?? false;

  TaskEither<AppFailure, Unit> writeCompleted() => TaskEither<AppFailure, Unit>.tryCatch(
    () async {
      await _preferences.setBool(_completedKey, true);
      return unit;
    },
    (Object error, StackTrace stack) {
      log('complete', name: 'voxo.onboarding', stackTrace: stack);
      return const OnboardingSaveFailure();
    },
  );
}
