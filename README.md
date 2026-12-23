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
| `003` | Mobile Engineering Explained | App Lifecycle & Background States | `experiments/003-app-lifecycle` | Planned |
