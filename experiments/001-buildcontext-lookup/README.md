# 001 — Why `BuildContext` Is Not Just a Widget Parameter

## Hypothesis & Unexpected Behavior
In `BrokenDrawerPage`, `Scaffold` is right there in the `build()` method, yet calling `Scaffold.of(context).openDrawer()` throws:

> `Scaffold.of() called with a context that does not contain a Scaffold.`

## Under the Hood
In Flutter, `Element` implements `BuildContext`:

```dart
abstract class Element extends DiagnosticableTree implements BuildContext
```

The `context` passed into `BrokenDrawerPage.build(BuildContext context)` is the `Element` of `BrokenDrawerPage` itself — which sits **above** `Scaffold` in the Element tree. `Scaffold.of(context)` walks **upward** toward the root, so it never sees the `Scaffold` below it.

## How to Run

```bash
flutter pub get
flutter analyze
flutter test
```
