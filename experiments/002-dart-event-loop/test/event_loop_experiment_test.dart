import 'package:test/test.dart';

import 'package:dart_event_loop_experiment/event_loop_experiment.dart';

void main() {
  test('Future.sync runs synchronously and microtasks drain before events', () async {
    final order = await runExecutionOrderExperiment();
    expect(order, equals(['1', '4', '5', '3', '2']));
  });

  test('All chained microtasks drain before an earlier-scheduled Event Future', () async {
    final order = await runMicrotaskPriorityExperiment(5);
    expect(
      order,
      equals(['micro-5', 'micro-4', 'micro-3', 'micro-2', 'micro-1', 'event']),
    );
  });
}
