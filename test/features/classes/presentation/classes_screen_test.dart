import 'package:flutter_test/flutter_test.dart';
import 'package:voxo/features/classes/presentation/classes_screen.dart';

import '../../../helpers/pump_screen.dart';

void main() {
  testWidgets('shows the empty classes tab', (WidgetTester tester) async {
    await pumpScreen(tester, const ClassesScreen());

    expect(find.text('Mes classes'), findsOneWidget);
    expect(find.text('Aucune classe pour l’instant'), findsOneWidget);
    expect(find.bySemanticsLabel('Voxo'), findsOneWidget);
  });
}
