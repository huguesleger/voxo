import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/class_completed_screen.dart';
import 'package:voxo/features/appreciations/presentation/class_completion.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

import '../../../helpers/pump_screen.dart';

void main() {
  ClassCompletion completion(int written) => ClassCompletion(
    year: const SchoolYearId('2026-2027'),
    schoolClass: const ClassId('5e B'),
    className: '5e B',
    period: Period.t1,
    written: written,
  );

  testWidgets('celebrates the class with a full progress and the export', (WidgetTester tester) async {
    await pumpScreen(tester, ClassCompletedScreen(completion: completion(4)));

    expect(find.text('Classe terminée !'), findsOneWidget);
    expect(find.text('5e B · 1er trimestre'), findsOneWidget);
    expect(
      find.text(
        'Les 4 appréciations de la 5e B sont rédigées. Il ne reste plus qu’à les exporter.',
        findRichText: true,
      ),
      findsOneWidget,
    );
    expect(find.text('4 / 4'), findsOneWidget);
    expect(tester.widget<VxProgressBar>(find.byType(VxProgressBar)).value, 1);
    expect(find.text('Exporter la 5e B'), findsOneWidget);
    expect(find.text('Retour à mes classes'), findsOneWidget);
    expect(find.textContaining('Relire'), findsNothing);
    expect(find.byIcon(VxIcons.close), findsOneWidget);
  });

  testWidgets('speaks of a single appreciation', (WidgetTester tester) async {
    await pumpScreen(tester, ClassCompletedScreen(completion: completion(1)));

    expect(
      find.text('L’appréciation de la 5e B est rédigée. Il ne reste plus qu’à l’exporter.', findRichText: true),
      findsOneWidget,
    );
    expect(find.text('1 / 1'), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
