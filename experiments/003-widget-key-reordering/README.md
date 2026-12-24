# 003 — Why StatefulWidget Loses Its State When Reordered

## Hypothesis & Unexpected Behavior
In `UnkeyedSwapDemo`, we increment tile `A` (`A: 1`, `B: 0`) and swap the two widgets.
After rebuilding, tile `B` suddenly displays `B: 1` and tile `A` drops to `A: 0`.

## Under the Hood
`State` is attached to the **Element**, not the **Widget**.
During rebuild, Flutter compares children via `Widget.canUpdate(oldWidget, newWidget)`:

```dart
static bool canUpdate(Widget oldWidget, Widget newWidget) {
  return oldWidget.runtimeType == newWidget.runtimeType
      && oldWidget.key == newWidget.key;
}
```

When `key` is `null` on both tiles, `null == null` is `true` — so Flutter reuses the Element at index 0 (along with its `State`!) for widget `B`. Adding `ValueKey('A')` and `ValueKey('B')` lets Flutter match and move each Element with its State.

## How to Run

```bash
flutter pub get
flutter analyze
flutter test
```
