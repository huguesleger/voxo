import 'package:flutter_test/flutter_test.dart';
import 'package:voxo/features/gallery/presentation/gallery_screen.dart';

import '../../../helpers/pump_screen.dart';

void main() {
  testWidgets('renders every section of the design system', (WidgetTester tester) async {
    await pumpScreen(tester, const GalleryScreen());

    expect(tester.takeException(), isNull);
    expect(find.text('Galerie'), findsOneWidget);
    expect(find.text('Couleurs'), findsOneWidget);
  });
}
