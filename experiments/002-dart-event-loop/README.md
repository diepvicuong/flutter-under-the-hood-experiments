# 002 — Dart Event Loop: Microtask Queue vs Event Queue

## Hypothesis & Unexpected Behavior
In `runExecutionOrderExperiment()`, futures are created in this order:
1. `log.add('1')`
2. `Future(() => log.add('2'))`
3. `Future.microtask(() => log.add('3'))`
4. `Future.sync(() => log.add('4'))`
5. `log.add('5')`

Yet the actual output is `['1', '4', '5', '3', '2']`.

## Under the Hood
- `Future.sync` executes its callback **synchronously** on the current call stack (that is why `4` runs before `5`).
- Once synchronous code finishes, Dart drains the **entire Microtask Queue** (`3`) before picking **one** item from the **Event Queue** (`2`).
- Chained microtasks keep jumping ahead of the Event Queue, which can starve UI frames or I/O events if overused.

## How to Run

```bash
dart pub get
dart analyze
dart test
```
