import 'package:permission_handler/permission_handler.dart';
import 'package:voxo/features/dictation/domain/microphone_access.dart';

MicrophoneAccess permissionStatusesToMicrophoneAccess(Iterable<PermissionStatus> statuses) =>
    statuses.every((PermissionStatus status) => status.isGranted || status.isLimited || status.isProvisional)
    ? MicrophoneAccess.granted
    : statuses.any((PermissionStatus status) => status.isPermanentlyDenied || status.isRestricted)
    ? MicrophoneAccess.blocked
    : MicrophoneAccess.askable;
