import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';

abstract interface class OnboardingRepository {
  bool get completed;

  TaskEither<AppFailure, Unit> complete();
}
