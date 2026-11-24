import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/motion.dart';

/// Bottom-tab container with a shared-axis transition: the new tab slides in
/// a short distance from the side of the tapped tab while cross-fading over
/// the old one (which drifts the other way and fades out). No blank frame
/// between tabs, unlike a fade from zero.
///
/// Visited tabs stay alive (state and scroll position preserved, offstage
/// tabs don't tick); tabs are built lazily on first visit.
class FadeIndexedStack extends StatefulWidget {
  final int index;
  final List<Widget> children;

  const FadeIndexedStack({super.key, required this.index, required this.children});

  @override
  State<FadeIndexedStack> createState() => _FadeIndexedStackState();
}

class _FadeIndexedStackState extends State<FadeIndexedStack> with SingleTickerProviderStateMixin {
  static const _duration = Duration(milliseconds: 280);
  static const _shift = 24.0;

  late final AnimationController _c = AnimationController(vsync: this, duration: _duration, value: 1)
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed && mounted) setState(() => _previous = null);
    });
  late final Set<int> _visited = {widget.index};
  int? _previous;

  @override
  void didUpdateWidget(covariant FadeIndexedStack old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index) {
      _visited.add(widget.index);
      if (AppMotion.reduced(context)) {
        _previous = null;
        _c.value = 1;
      } else {
        _previous = old.index;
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
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final prev = _previous;
    // Moving to a tab further along the bar enters from the reading end.
    final forward = prev == null || widget.index > prev;
    final sign = (forward ? 1.0 : -1.0) * (rtl ? -1.0 : 1.0);

    final enter = CurvedAnimation(parent: _c, curve: Curves.easeOutQuint);
    final exit = CurvedAnimation(parent: _c, curve: const Interval(0, 0.6, curve: Curves.easeOut));

    return Stack(
      fit: StackFit.expand,
      children: [
        for (var i = 0; i < widget.children.length; i++)
          if (_visited.contains(i))
            KeyedSubtree(
              key: ValueKey('tab-$i'),
              child: _layer(
              index: i,
              enter: enter,
              exit: exit,
              sign: sign,
              child: widget.children[i],
            ),
            ),
      ],
    );
  }

  Widget _layer({
    required int index,
    required Animation<double> enter,
    required Animation<double> exit,
    required double sign,
    required Widget child,
  }) {
    final isCurrent = index == widget.index;
    final isLeaving = index == _previous;
    final visible = isCurrent || isLeaving;
    // Same wrapper chain in every state so a tab never loses its State
    // (scroll position, loaded data) when it goes on / offstage.
    return Offstage(
      offstage: !visible,
      child: TickerMode(
        enabled: isCurrent,
        child: IgnorePointer(
          ignoring: !isCurrent,
          child: AnimatedBuilder(
            animation: _c,
            builder: (_, c) {
              double opacity = 1, dx = 0;
              if (isCurrent && _previous != null) {
                opacity = enter.value;
                dx = sign * _shift * (1 - enter.value);
              } else if (isLeaving) {
                opacity = 1 - exit.value;
                dx = -sign * _shift * 0.5 * exit.value;
              }
              return Opacity(
                opacity: opacity,
                child: Transform.translate(offset: Offset(dx, 0), child: c),
              );
            },
            child: child,
          ),
        ),
      ),
    );
  }
}
