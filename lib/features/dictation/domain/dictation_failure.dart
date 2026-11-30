import 'package:voxo/core/core.dart';

final class SpeechPermissionDenied extends AppFailure {
  const SpeechPermissionDenied();
}

final class SpeechUnavailable extends AppFailure {
  const SpeechUnavailable();
}

final class SpeechInterrupted extends AppFailure {
  const SpeechInterrupted();
}

final class SpeechOnDeviceUnavailable extends AppFailure {
  const SpeechOnDeviceUnavailable();
}
