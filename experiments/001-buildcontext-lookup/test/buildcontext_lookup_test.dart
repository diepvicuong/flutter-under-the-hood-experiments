import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:buildcontext_lookup_experiment/main.dart';

void main() {
  testWidgets(
    'BrokenDrawerPage throws FlutterError because context is above Scaffold',
    (tester) async {
      await tester.pumpWidget(const MaterialApp(home: BrokenDrawerPage()));

      await tester.tap(find.text('Open Drawer'));
      await tester.pump();

      final Object? exception = tester.takeException();
      expect(exception, isA<FlutterError>());
      expect(
        exception.toString(),
        contains('Scaffold.of() called with a context that does not contain a Scaffold'),
      );
    },
  );

  testWidgets(
    'BuilderFixedDrawerPage opens drawer using inner Builder context',
    (tester) async {
      await tester.pumpWidget(const MaterialApp(home: BuilderFixedDrawerPage()));

      await tester.tap(find.text('Open Drawer'));
      await tester.pumpAndSettle();

      expect(find.text('Drawer Opened'), findsOneWidget);
    },
  );

  testWidgets(
    'ExtractedWidgetDrawerPage opens drawer using child widget context',
    (tester) async {
      await tester.pumpWidget(const MaterialApp(home: ExtractedWidgetDrawerPage()));

      await tester.tap(find.text('Open Drawer'));
      await tester.pumpAndSettle();

      expect(find.text('Drawer Opened'), findsOneWidget);
    },
  );
}
