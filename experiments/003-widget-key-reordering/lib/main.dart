import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: KeyedSwapDemo()));
}

class StatefulCounterTile extends StatefulWidget {
  const StatefulCounterTile({
    super.key,
    required this.label,
    required this.initialCount,
  });

  final String label;
  final int initialCount;

  @override
  State<StatefulCounterTile> createState() => _StatefulCounterTileState();
}

class _StatefulCounterTileState extends State<StatefulCounterTile> {
  // Mutable State lives on the Element's State object, NOT on the Widget.
  late int _count;

  @override
  void initState() {
    super.initState();
    _count = widget.initialCount;
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('${widget.label}: $_count'),
      trailing: ElevatedButton(
        onPressed: () => setState(() => _count += 1),
        child: Text('Increment ${widget.label}'),
      ),
    );
  }
}

/// Without Keys, Flutter matches Elements by runtimeType & index.
/// Swapping the two Widgets leaves State(count) stuck at index 0 & index 1.
class UnkeyedSwapDemo extends StatefulWidget {
  const UnkeyedSwapDemo({super.key});

  @override
  State<UnkeyedSwapDemo> createState() => _UnkeyedSwapDemoState();
}

class _UnkeyedSwapDemoState extends State<UnkeyedSwapDemo> {
  bool _swapped = false;

  @override
  Widget build(BuildContext context) {
    final tiles = _swapped
        ? const [
            StatefulCounterTile(label: 'B', initialCount: 0),
            StatefulCounterTile(label: 'A', initialCount: 0),
          ]
        : const [
            StatefulCounterTile(label: 'A', initialCount: 0),
            StatefulCounterTile(label: 'B', initialCount: 0),
          ];

    return Scaffold(
      body: Column(
        children: [
          ...tiles,
          ElevatedButton(
            onPressed: () => setState(() => _swapped = !_swapped),
            child: const Text('Swap'),
          ),
        ],
      ),
    );
  }
}

/// With ValueKey, Widget.canUpdate checks (runtimeType && key), so Flutter
/// moves the existing Element + State together with its Widget.
class KeyedSwapDemo extends StatefulWidget {
  const KeyedSwapDemo({super.key});

  @override
  State<KeyedSwapDemo> createState() => _KeyedSwapDemoState();
}

class _KeyedSwapDemoState extends State<KeyedSwapDemo> {
  bool _swapped = false;

  @override
  Widget build(BuildContext context) {
    final tiles = _swapped
        ? const [
            StatefulCounterTile(key: ValueKey('B'), label: 'B', initialCount: 0),
            StatefulCounterTile(key: ValueKey('A'), label: 'A', initialCount: 0),
          ]
        : const [
            StatefulCounterTile(key: ValueKey('A'), label: 'A', initialCount: 0),
            StatefulCounterTile(key: ValueKey('B'), label: 'B', initialCount: 0),
          ];

    return Scaffold(
      body: Column(
        children: [
          ...tiles,
          ElevatedButton(
            onPressed: () => setState(() => _swapped = !_swapped),
            child: const Text('Swap'),
          ),
        ],
      ),
    );
  }
}
