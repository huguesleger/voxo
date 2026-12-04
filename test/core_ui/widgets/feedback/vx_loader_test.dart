import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lottie/lottie.dart';
import 'package:voxo/core_ui/core_ui.dart';

void main() {
  Future<void> pumpLoader(WidgetTester tester, {required bool reduceMotion, bool onBlue = false}) => tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: VxLoader(onBlue: onBlue),
      ),
    ),
  );

  LottieBuilder lottie(WidgetTester tester) => tester.widget<LottieBuilder>(find.byType(LottieBuilder));

  testWidgets('plays the dots in a loop', (WidgetTester tester) async {
    await pumpLoader(tester, reduceMotion: false);
    expect(lottie(tester).animate, isTrue);
    expect(lottie(tester).delegates, isNull);
  });

  testWidgets('recolours the dots on a blue page', (WidgetTester tester) async {
    await pumpLoader(tester, reduceMotion: false, onBlue: true);
    expect(lottie(tester).delegates?.values, hasLength(3));
  });

  testWidgets('keeps the dots still when the system reduces motion', (WidgetTester tester) async {
    await pumpLoader(tester, reduceMotion: true);
    expect(lottie(tester).animate, isFalse);
  });
}
