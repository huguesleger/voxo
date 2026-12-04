import 'package:flutter_test/flutter_test.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:voxo/features/dictation/data/mappers/microphone_access_mapper.dart';
import 'package:voxo/features/dictation/domain/microphone_access.dart';

void main() {
  test('grants the microphone only when every permission is granted', () {
    expect(
      permissionStatusesToMicrophoneAccess(<PermissionStatus>[PermissionStatus.granted, PermissionStatus.limited]),
      MicrophoneAccess.granted,
    );
  });

  test('can still ask while a permission was never refused for good', () {
    expect(
      permissionStatusesToMicrophoneAccess(<PermissionStatus>[PermissionStatus.granted, PermissionStatus.denied]),
      MicrophoneAccess.askable,
    );
  });

  test('sends to the settings once a permission is refused for good or restricted', () {
    expect(
      permissionStatusesToMicrophoneAccess(<PermissionStatus>[
        PermissionStatus.denied,
        PermissionStatus.permanentlyDenied,
      ]),
      MicrophoneAccess.blocked,
    );
    expect(
      permissionStatusesToMicrophoneAccess(<PermissionStatus>[PermissionStatus.restricted]),
      MicrophoneAccess.blocked,
    );
  });
}
