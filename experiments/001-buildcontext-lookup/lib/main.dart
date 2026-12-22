import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: ExtractedWidgetDrawerPage()));
}

/// 1. Unexpected behavior:
/// `context` here belongs to `BrokenDrawerPage` (above `Scaffold`),
/// so `Scaffold.of(context)` walks UP the Element tree and finds no `Scaffold`.
class BrokenDrawerPage extends StatelessWidget {
  const BrokenDrawerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Drawer(
        child: Center(child: Text('Drawer Opened')),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Scaffold.of(context).openDrawer(),
          child: const Text('Open Drawer'),
        ),
      ),
    );
  }
}

/// 2. Quick fix with `Builder`:
/// `Builder` inserts a new `Element` below `Scaffold`, giving us `innerContext`
/// whose parent chain includes `ScaffoldElement`.
class BuilderFixedDrawerPage extends StatelessWidget {
  const BuilderFixedDrawerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Drawer(
        child: Center(child: Text('Drawer Opened')),
      ),
      body: Center(
        child: Builder(
          builder: (innerContext) => ElevatedButton(
            onPressed: () => Scaffold.of(innerContext).openDrawer(),
            child: const Text('Open Drawer'),
          ),
        ),
      ),
    );
  }
}

/// 3. Idiomatic fix in real apps:
/// Extract a child widget so its own `build(BuildContext context)` receives
/// an `Element` mounted below `Scaffold`.
class ExtractedWidgetDrawerPage extends StatelessWidget {
  const ExtractedWidgetDrawerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      drawer: Drawer(
        child: Center(child: Text('Drawer Opened')),
      ),
      body: Center(child: _OpenDrawerButton()),
    );
  }
}

class _OpenDrawerButton extends StatelessWidget {
  const _OpenDrawerButton();

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => Scaffold.of(context).openDrawer(),
      child: const Text('Open Drawer'),
    );
  }
}
