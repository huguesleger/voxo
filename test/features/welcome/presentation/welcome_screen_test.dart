import 'package:flutter_test/flutter_test.dart';
import 'package:voxo/features/welcome/presentation/welcome_screen.dart';

import '../../../helpers/pump_screen.dart';

void main() {
  testWidgets('shows the promise and the two entry points', (WidgetTester tester) async {
    await pumpScreen(tester, const WelcomeScreen());

    expect(find.text('Vos appréciations,\nà voix haute.'), findsOneWidget);
    expect(find.text('Commencer'), findsOneWidget);
    expect(find.text('J’ai déjà un compte'), findsOneWidget);
  });
}
