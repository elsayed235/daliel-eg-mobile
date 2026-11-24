import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/res.dart';

/// Pull-to-refresh with the app logo instead of the default spinner: the
/// small logo grows / fades in as you pull, then pulses while refreshing.
/// Use as the first sliver of a CustomScrollView with bouncing physics.
class LogoRefreshControl extends StatelessWidget {
  final Future<void> Function() onRefresh;

  const LogoRefreshControl({super.key, required this.onRefresh});

  static const double _trigger = 80;
  static const double _extent = 56;

  @override
  Widget build(BuildContext context) {
    return CupertinoSliverRefreshControl(
      refreshTriggerPullDistance: _trigger,
      refreshIndicatorExtent: _extent,
      onRefresh: onRefresh,
      builder: (context, mode, pulled, trigger, extent) {
        final progress = (pulled / trigger).clamp(0.0, 1.0);
        final refreshing = mode == RefreshIndicatorMode.refresh || mode == RefreshIndicatorMode.armed;
        return Center(
          child: Opacity(
            opacity: mode == RefreshIndicatorMode.inactive ? 0 : (refreshing ? 1 : progress),
            child: refreshing
                ? const _PulsingLogo()
                : Transform.rotate(
                    angle: (1 - progress) * -math.pi / 4,
                    child: Transform.scale(scale: 0.5 + progress * 0.5, child: const _Logo()),
                  ),
          ),
        );
      },
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) => Image.asset(Res.logo, width: 30, height: 30);
}

class _PulsingLogo extends StatefulWidget {
  const _PulsingLogo();

  @override
  State<_PulsingLogo> createState() => _PulsingLogoState();
}

class _PulsingLogoState extends State<_PulsingLogo> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween(begin: 0.86, end: 1.08).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
      child: const _Logo(),
    );
  }
}
