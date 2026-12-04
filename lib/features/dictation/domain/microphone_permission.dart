import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/dictation/domain/microphone_access.dart';

abstract interface class MicrophonePermission {
  TaskEither<AppFailure, MicrophoneAccess> check();
  TaskEither<AppFailure, MicrophoneAccess> request();
  TaskEither<AppFailure, Unit> openSettings();
}
