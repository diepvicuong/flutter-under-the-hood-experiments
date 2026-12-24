import 'package:test/test.dart';

import 'package:dart_async_vs_isolate_experiment/async_vs_isolate.dart';

void main() {
  const workIterations = 120000000;

  test('async function with CPU work blocks main isolate timer ticks', () async {
    final report = await measureMainIsolateTicks(
      task: () => runOnMainIsolateAsync(workIterations),
    );
    expect(report.result, greaterThan(0));
    expect(report.timerTicksDuringWork, equals(0));
  });

  test('Isolate.run() lets main isolate timer ticks fire during CPU work', () async {
    final report = await measureMainIsolateTicks(
      task: () => runOnWorkerIsolate(workIterations),
    );
    expect(report.result, greaterThan(0));
    expect(report.timerTicksDuringWork, greaterThan(0));
  });
}
