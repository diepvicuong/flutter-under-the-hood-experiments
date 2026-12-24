import 'dart:async';
import 'dart:isolate';

/// CPU-bound synchronous work (no I/O, no awaits).
int heavyCpuWork(int iterations) {
  var acc = 0;
  for (var i = 1; i <= iterations; i++) {
    acc = (acc + i * 31) % 1000000007;
  }
  return acc;
}

/// Runs on the SAME Main Isolate thread despite being marked `async`.
Future<int> runOnMainIsolateAsync(int iterations) async {
  return heavyCpuWork(iterations);
}

/// Offloads CPU work to a separate Worker Isolate with its own thread & memory.
Future<int> runOnWorkerIsolate(int iterations) {
  return Isolate.run(() => heavyCpuWork(iterations));
}

Future<({int result, int timerTicksDuringWork})> measureMainIsolateTicks({
  required Future<int> Function() task,
}) async {
  var ticks = 0;
  final timer = Timer.periodic(const Duration(milliseconds: 5), (_) {
    ticks += 1;
  });

  try {
    final result = await task();
    return (result: result, timerTicksDuringWork: ticks);
  } finally {
    timer.cancel();
  }
}
