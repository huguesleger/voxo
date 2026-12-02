import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lottie/lottie.dart';
import 'package:voxo/core_ui/core_ui.dart';

void main() {
  Future<void> pumpHalo(WidgetTester tester, {required bool reduceMotion}) => tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: const Directionality(textDirection: TextDirection.ltr, child: VxVoiceHalo()),
    ),
  );

  testWidgets('plays the looping wave animation', (WidgetTester tester) async {
    await pumpHalo(tester, reduceMotion: false);
    expect(find.byType(LottieBuilder), findsOneWidget);
    expect(find.byType(SvgPicture), findsNothing);
  });

  testWidgets('shows the still waveform when the system reduces motion', (WidgetTester tester) async {
    await pumpHalo(tester, reduceMotion: true);
    expect(find.byType(SvgPicture), findsOneWidget);
    expect(find.byType(LottieBuilder), findsNothing);
  });
}
