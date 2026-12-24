# 004 — `async` Does Not Run Your Code on Another Thread

## Hypothesis & Unexpected Behavior
Developers often wrap heavy CPU parsing or loops in `Future<T> foo() async` expecting it not to freeze the UI.
In `measureMainIsolateTicks()`, a `5ms` `Timer.periodic` receives **0 ticks** while `runOnMainIsolateAsync()` runs — because the Event Loop is completely blocked.

## Under the Hood
`async` / `await` is **concurrency on one thread** (the Main Isolate's Event Loop), great for waiting on network or disk I/O.
For CPU-bound work, `Isolate.run()` spawns a Worker Isolate with its own thread and memory heap, leaving the Main Isolate free to render 60/120 FPS frames.

## How to Run

```bash
dart pub get
dart analyze
dart test
```
