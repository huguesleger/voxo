import 'package:flutter/widgets.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voxo/app/app.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/domain/app_version.dart';
import 'package:voxo/core/i18n/translations.g.dart';

const Duration _splashDuration = Duration(seconds: 3);

Future<void> main() async {
  FlutterNativeSplash.preserve(widgetsBinding: WidgetsFlutterBinding.ensureInitialized());
  Future<void>.delayed(_splashDuration, FlutterNativeSplash.remove);
  configureDependencies(
    AppVersion((await PackageInfo.fromPlatform()).version),
    await SharedPreferencesWithCache.create(cacheOptions: const SharedPreferencesWithCacheOptions()),
  );
  runApp(TranslationProvider(child: const App()));
}
