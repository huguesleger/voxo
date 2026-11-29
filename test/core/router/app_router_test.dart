import 'package:flutter_test/flutter_test.dart';
import 'package:voxo/core/router/route_paths.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('opens on the welcome screen', (WidgetTester tester) async {
    await pumpApp(tester, location: welcomePath);

    expect(find.bySemanticsLabel('Voxo'), findsOneWidget);
    expect(find.text('Commencer'), findsOneWidget);
  });
}
