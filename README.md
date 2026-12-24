# Flutter Under the Hood — Experiments

> **Understand what's happening under the hood.**  
> *Simple experiments. Clear visuals. Deep understanding.*

This repository contains minimal, reproducible Flutter and Dart experiments backing my technical breakdowns on LinkedIn. Every experiment includes runnable code and automated tests (`flutter test` / `dart test`) verifying the observed behavior.

## How to Run Any Experiment

```bash
cd experiments/<experiment-folder>
flutter pub get
flutter test
```

## Experiments Index

| # | Series | Topic | Experiment | Status |
| :--- | :--- | :--- | :--- | :--- |
| `001` | Flutter Under the Hood | Why `BuildContext` Is Not Just a Widget Parameter | [`experiments/001-buildcontext-lookup`](experiments/001-buildcontext-lookup) | Live |
| `002` | Dart Demystified | Microtask Queue vs Event Queue | [`experiments/002-dart-event-loop`](experiments/002-dart-event-loop) | Live |
| `003` | Flutter Under the Hood | Why StatefulWidget Loses State When Reordered | [`experiments/003-widget-key-reordering`](experiments/003-widget-key-reordering) | Live |
| `004` | Dart Demystified | Why `async` Does Not Run on Another Thread | [`experiments/004-dart-async-vs-isolate`](experiments/004-dart-async-vs-isolate) | Live |
| `005` | Mobile Engineering Explained | Why Naive HTTP Retries Break Your Backend | [`experiments/005-retry-backoff-jitter`](experiments/005-retry-backoff-jitter) | Live |
