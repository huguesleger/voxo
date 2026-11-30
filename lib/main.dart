import 'package:flutter/widgets.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:voxo/app/app.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/i18n/translations.g.dart';

const Duration _splashDuration = Duration(seconds: 3);

void main() {
  FlutterNativeSplash.preserve(widgetsBinding: WidgetsFlutterBinding.ensureInitialized());
  Future<void>.delayed(_splashDuration, FlutterNativeSplash.remove);
  configureDependencies();
  runApp(TranslationProvider(child: const App()));
}
