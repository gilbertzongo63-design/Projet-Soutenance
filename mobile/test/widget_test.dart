import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eco_recycle_mobile/app.dart';

void main() {
  testWidgets('app starts and shows home content and scanner entry point', (
    tester,
  ) async {
    await tester.pumpWidget(const EcoRecycleApp());

    expect(find.text('Accueil'), findsOneWidget);
    expect(find.text('Historique'), findsOneWidget);
    expect(find.text('Hello, Julian!'), findsOneWidget);
    expect(find.byIcon(Icons.qr_code_scanner_rounded), findsOneWidget);
  });
}
