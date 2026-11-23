import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/motion.dart';

/// Bottom-tab container: keeps visited tabs alive (state and scroll position
/// preserved) and fades + slightly scales the selected tab in.
///
/// Tabs are built lazily on first visit so launching the app doesn't spin up
/// every tab (and its network requests) at once.
class FadeIndexedStack extends StatefulWidget {
  final int index;
  final List<Widget> children;

  const FadeIndexedStack({super.key, required this.index, required this.children});

  @override
  State<FadeIndexedStack> createState() => _FadeIndexedStackState();
}

class _FadeIndexedStackState extends State<FadeIndexedStack> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: AppMotion.base, value: 1);
  late final Set<int> _visited = {widget.index};

  @override
  void didUpdateWidget(covariant FadeIndexedStack old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index) {
      _visited.add(widget.index);
      if (AppMotion.reduced(context)) {
        _c.value = 1;
      } else {
        _c.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(parent: _c, curve: AppMotion.enter);
    return FadeTransition(
      opacity: Tween<double>(begin: 0.0, end: 1).animate(curved),
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.985, end: 1).animate(curved),
        child: IndexedStack(
          index: widget.index,
          children: [
            for (var i = 0; i < widget.children.length; i++)
              // Off-screen tabs don't tick animations (TickerMode) and aren't
              // built until first visited.
              TickerMode(
                enabled: i == widget.index,
                child: _visited.contains(i) ? widget.children[i] : const SizedBox.shrink(),
              ),
          ],
        ),
      ),
    );
  }
}
