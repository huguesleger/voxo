import 'dart:developer';
import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/dictation/data/mappers/microphone_access_mapper.dart';
import 'package:voxo/features/dictation/domain/dictation_failure.dart';
import 'package:voxo/features/dictation/domain/microphone_access.dart';
import 'package:voxo/features/dictation/domain/microphone_permission.dart';

final class PermissionHandlerMicrophonePermission implements MicrophonePermission {
  const PermissionHandlerMicrophonePermission();

  List<Permission> get _permissions =>
      Platform.isIOS ? <Permission>[Permission.microphone, Permission.speech] : <Permission>[Permission.microphone];

  @override
  TaskEither<AppFailure, MicrophoneAccess> check() => _access(
    'check',
    () => Future.wait(_permissions.map((Permission permission) => permission.status)),
  );

  @override
  TaskEither<AppFailure, MicrophoneAccess> request() => _access(
    'request',
    () async => (await _permissions.request()).values.toList(),
  );

  @override
  TaskEither<AppFailure, Unit> openSettings() => TaskEither<AppFailure, Unit>.tryCatch(
    () async {
      await openAppSettings();
      return unit;
    },
    (Object error, StackTrace stack) {
      log('openSettings', name: 'voxo.dictation', stackTrace: stack);
      return const SpeechUnavailable();
    },
  );

  TaskEither<AppFailure, MicrophoneAccess> _access(String step, Future<List<PermissionStatus>> Function() statuses) =>
      TaskEither<AppFailure, MicrophoneAccess>.tryCatch(
        () async => permissionStatusesToMicrophoneAccess(await statuses()),
        (Object error, StackTrace stack) {
          log(step, name: 'voxo.dictation', stackTrace: stack);
          return const SpeechUnavailable();
        },
      );
}
