import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:widget_key_reordering_experiment/main.dart';

void main() {
  testWidgets(
    'UnkeyedSwapDemo keeps State stuck at index 0 when widgets are swapped',
    (tester) async {
      await tester.pumpWidget(const MaterialApp(home: UnkeyedSwapDemo()));

      await tester.tap(find.text('Increment A'));
      await tester.pump();
      expect(find.text('A: 1'), findsOneWidget);
      expect(find.text('B: 0'), findsOneWidget);

      await tester.tap(find.text('Swap'));
      await tester.pump();

      // Unexpected: Widget 'B' moved to index 0, so it inherited A's State (1)!
      expect(find.text('B: 1'), findsOneWidget);
      expect(find.text('A: 0'), findsOneWidget);
    },
  );

  testWidgets(
    'KeyedSwapDemo moves Element and State together when ValueKey is provided',
    (tester) async {
      await tester.pumpWidget(const MaterialApp(home: KeyedSwapDemo()));

      await tester.tap(find.text('Increment A'));
      await tester.pump();
      expect(find.text('A: 1'), findsOneWidget);
      expect(find.text('B: 0'), findsOneWidget);

      await tester.tap(find.text('Swap'));
      await tester.pump();

      // Fixed: A keeps count 1, B keeps count 0.
      expect(find.text('B: 0'), findsOneWidget);
      expect(find.text('A: 1'), findsOneWidget);
    },
  );
}
