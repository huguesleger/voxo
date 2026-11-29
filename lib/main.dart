import 'package:flutter/widgets.dart';
import 'package:voxo/app/app.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/i18n/translations.g.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(TranslationProvider(child: const App()));
}
