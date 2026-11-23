import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/motion.dart';

/// Soft, slowly drifting gradient blobs: a quiet "alive" background for hero
/// areas. One controller, painted in its own layer (RepaintBoundary) so it
/// never repaints the content above it. Static when reduce-motion is on, and
/// paused automatically when the tab is off-screen (TickerMode).
class AmbientOrbs extends StatefulWidget {
  final List<Color> colors;
  final Duration period;

  const AmbientOrbs({super.key, required this.colors, this.period = const Duration(seconds: 16)});

  @override
  State<AmbientOrbs> createState() => _AmbientOrbsState();
}

class _AmbientOrbsState extends State<AmbientOrbs> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.period);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMotion.reduced(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: IgnorePointer(
        child: CustomPaint(
          painter: _OrbsPainter(_c, widget.colors),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _OrbsPainter extends CustomPainter {
  final Animation<double> t;
  final List<Color> colors;

  _OrbsPainter(this.t, this.colors) : super(repaint: t);

  @override
  void paint(Canvas canvas, Size size) {
    final a = t.value * 2 * math.pi;
    // (centre x, centre y, radius, phase) as fractions of the size.
    final specs = <List<double>>[
      [0.85, 0.15, 0.55, 0],
      [0.10, 0.55, 0.45, 2.1],
      [0.55, 0.95, 0.40, 4.2],
    ];
    for (var i = 0; i < specs.length && i < colors.length; i++) {
      final s = specs[i];
      final dx = math.sin(a + s[3]) * size.width * 0.06;
      final dy = math.cos(a * 0.8 + s[3]) * size.height * 0.08;
      final center = Offset(s[0] * size.width + dx, s[1] * size.height + dy);
      final radius = s[2] * size.width;
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [colors[i], colors[i].withOpacity(0)],
        ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _OrbsPainter old) => old.colors != colors;
}
