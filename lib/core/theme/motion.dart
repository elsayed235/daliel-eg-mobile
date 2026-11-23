import 'package:flutter/material.dart';

/// Motion tokens. One place for durations / curves so the app moves with a
/// consistent rhythm: things that arrive decelerate, things that leave
/// accelerate, micro-feedback is fast.
class AppMotion {
  AppMotion._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration base = Duration(milliseconds: 240);
  static const Duration slow = Duration(milliseconds: 360);

  /// Arriving elements (enter, expand).
  static const Curve enter = Curves.easeOutCubic;

  /// Leaving elements (exit, collapse).
  static const Curve exit = Curves.easeInCubic;

  /// Playful pop for small confirmations (favourite, follow).
  static const Curve pop = Curves.easeOutBack;

  /// True when the user asked the OS to reduce motion.
  static bool reduced(BuildContext context) => MediaQuery.maybeDisableAnimationsOf(context) ?? false;
}

/// Android page transition: the new page slides in a short distance from the
/// reading direction while fading in; the page underneath drifts slightly the
/// other way (parallax). Direction follows RTL/LTR. iOS keeps the native
/// Cupertino transition (with swipe-back).
///
/// Replaces the previous 500 ms cross-fade on every route, which felt slow.
class AppPageTransitionsBuilder extends PageTransitionsBuilder {
  const AppPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (AppMotion.reduced(context)) {
      return FadeTransition(opacity: animation, child: child);
    }
    final dir = Directionality.of(context) == TextDirection.rtl ? -1.0 : 1.0;
    final incoming = CurvedAnimation(parent: animation, curve: AppMotion.enter, reverseCurve: AppMotion.exit);
    final outgoing = CurvedAnimation(parent: secondaryAnimation, curve: AppMotion.enter, reverseCurve: AppMotion.exit);

    return SlideTransition(
      position: Tween<Offset>(begin: Offset.zero, end: Offset(-0.08 * dir, 0)).animate(outgoing),
      child: SlideTransition(
        position: Tween<Offset>(begin: Offset(0.14 * dir, 0), end: Offset.zero).animate(incoming),
        child: FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: const Interval(0, 0.7, curve: Curves.easeOut)),
          child: child,
        ),
      ),
    );
  }
}

/// One-shot fade + rise used for content appearing for the first time.
class FadeSlideIn extends StatelessWidget {
  final Widget child;
  final Duration delay;
  final double offsetY;

  const FadeSlideIn({super.key, required this.child, this.delay = Duration.zero, this.offsetY = 12});

  @override
  Widget build(BuildContext context) {
    if (AppMotion.reduced(context)) return child;
    final total = AppMotion.slow + delay;
    final start = delay.inMilliseconds / total.inMilliseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: Interval(start, 1, curve: AppMotion.enter),
      child: child,
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, (1 - v) * offsetY), child: child),
      ),
    );
  }
}
