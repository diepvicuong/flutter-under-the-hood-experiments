import 'dart:async';

Future<List<String>> runExecutionOrderExperiment() async {
  final log = <String>[];

  log.add('1'); // Synchronous

  final eventFuture = Future(() => log.add('2')); // Event Queue
  final microtaskFuture = Future.microtask(() => log.add('3')); // Microtask Queue
  final syncFuture = Future.sync(() => log.add('4')); // Runs synchronously!

  log.add('5'); // Synchronous

  await Future.wait([eventFuture, microtaskFuture, syncFuture]);
  return log; // ['1', '4', '5', '3', '2']
}

Future<List<String>> runMicrotaskPriorityExperiment(int microtaskCount) async {
  final log = <String>[];

  // Scheduled first, but goes to the Event Queue.
  final eventFuture = Future(() => log.add('event'));

  // Recursively schedule microtasks; all of them drain before 'event' runs.
  final microDone = Completer<void>();
  void scheduleNext(int remaining) {
    if (remaining == 0) {
      microDone.complete();
      return;
    }
    scheduleMicrotask(() {
      log.add('micro-$remaining');
      scheduleNext(remaining - 1);
    });
  }

  scheduleNext(microtaskCount);

  await Future.wait([microDone.future, eventFuture]);
  return log;
}
