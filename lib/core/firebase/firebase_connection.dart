import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:voxo/core/firebase/firebase_options.dart';

class FirebaseConnection {
  static const _useEmulator = bool.fromEnvironment('FIREBASE_EMULATOR');
  static const _emulatorHost = String.fromEnvironment('FIREBASE_EMULATOR_HOST');
  static const _appCheckDebugToken = String.fromEnvironment('APP_CHECK_DEBUG_TOKEN');

  bool get isConfigured =>
      !kIsWeb && <TargetPlatform>[TargetPlatform.android, TargetPlatform.iOS].contains(defaultTargetPlatform);

  late final Future<FirebaseAuth> auth = _app.then((FirebaseApp app) async {
    final FirebaseAuth auth = FirebaseAuth.instanceFor(app: app);
    if (_useEmulator) await auth.useAuthEmulator(_emulatorHostName, 9099);
    return auth;
  });

  late final Future<FirebaseFirestore> firestore = _app.then((FirebaseApp app) {
    final FirebaseFirestore firestore = FirebaseFirestore.instanceFor(app: app);
    if (_useEmulator) firestore.useFirestoreEmulator(_emulatorHostName, 8080);
    return firestore;
  });

  late final Future<FirebaseApp> _app = _initializeApp().then((FirebaseApp app) async {
    if (!_useEmulator) await _activateAppCheck(app);
    return app;
  });

  /// Proves to Firebase that requests come from the genuine app, from the first call on.
  ///
  /// Release builds use Play Integrity and DeviceCheck. Debug builds use the debug providers with
  /// the shared token given by `--dart-define-from-file=config/app_check.json`
  /// (`APP_CHECK_DEBUG_TOKEN`), registered once in the Firebase console (App Check > Apps >
  /// Manage debug tokens) for the Android and the iOS app.
  Future<void> _activateAppCheck(FirebaseApp app) => FirebaseAppCheck.instanceFor(app: app).activate(
    providerAndroid: kDebugMode ? AndroidDebugProvider(debugToken: _debugToken) : const AndroidPlayIntegrityProvider(),
    providerApple: kDebugMode ? AppleDebugProvider(debugToken: _debugToken) : const AppleDeviceCheckProvider(),
  );

  String? get _debugToken => _appCheckDebugToken.isEmpty ? null : _appCheckDebugToken;

  Future<FirebaseApp> _initializeApp() => Firebase.initializeApp(
    options: _useEmulator
        ? DefaultFirebaseOptions.currentPlatform.copyWith(projectId: 'demo-voxo')
        : DefaultFirebaseOptions.currentPlatform,
  );

  String get _emulatorHostName => _emulatorHost.isNotEmpty
      ? _emulatorHost
      : defaultTargetPlatform == TargetPlatform.android
      ? '10.0.2.2'
      : 'localhost';
}
