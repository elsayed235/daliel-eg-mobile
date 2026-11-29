import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/errors/base_error.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/motion.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

/// Which illustration to show. Picked automatically from the icon the call
/// site passes (search-off → search, heart → favourites, ...), or set with
/// [EmptyStateView.kind].
enum EmptyKind { generic, search, favourites, places, offers, notifications, jobs, realEstate, error }

/// Empty / error state: an animated illustration (hills, trees and a floating
/// hero object that fits the list), title, message and an optional action
/// ("Try again", "Reset", ...).
class EmptyStateView extends StatelessWidget {
  final String icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final EmptyKind? kind;

  /// Draw the action as plain text instead of a solid button. For a gentle
  /// nudge ("browse the categories") a filled button shouts louder than the
  /// empty state it sits in.
  final bool actionIsText;

  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    this.kind,
    this.actionIsText = false,
  });

  /// Loading error with a "Try again" button.
  ///
  /// It used to say "no internet" for every failure, so a slow endpoint or a
  /// server error sent people off to check their wifi. Pass [error] and the
  /// view reports what actually went wrong; with nothing to go on it says
  /// only that the data would not load.
  EmptyStateView.error({super.key, required VoidCallback onRetry, String? message, Object? error})
      : icon = AppIcons.wifiOff,
        title = Translate.s.something_wrong,
        message = message ?? _reason(error),
        actionLabel = Translate.s.tryAgain,
        onAction = onRetry,
        actionIsText = false,
        kind = EmptyKind.error;

  /// The failure's own message when it has one worth showing, otherwise a
  /// plain "couldn't load". Raw Dio text (English, with URLs in it) is never
  /// shown to the user.
  static String _reason(Object? error) {
    final raw = error is BaseError ? error.message : null;
    if (raw == null || raw.trim().isEmpty || raw == 'null') return Translate.s.couldnt_load;
    final looksInternal = raw.contains('http') ||
        raw.contains('DioException') ||
        raw.contains('Exception') ||
        RegExp(r'^[\x00-\x7F]+$').hasMatch(raw) && raw.length > 60;
    return looksInternal ? Translate.s.couldnt_load : raw;
  }

  static EmptyKind _fromIcon(String icon) {
    if (icon == AppIcons.searchOff || icon == AppIcons.search) return EmptyKind.search;
    if (icon == AppIcons.heart || icon == AppIcons.heartFill) return EmptyKind.favourites;
    if (icon == AppIcons.store || icon == AppIcons.storeAdd) return EmptyKind.places;
    if (icon == AppIcons.tag || icon == AppIcons.offer) return EmptyKind.offers;
    if (icon == AppIcons.bell) return EmptyKind.notifications;
    if (icon == AppIcons.briefcase) return EmptyKind.jobs;
    if (icon == AppIcons.building) return EmptyKind.realEstate;
    if (icon == AppIcons.wifiOff) return EmptyKind.error;
    return EmptyKind.generic;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: FadeSlideIn(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EmptyIllustration(kind: kind ?? _fromIcon(icon)),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppTextStyle.s18_w700(color: colors.ink).copyWith(height: 1.4),
              ),
              if (message != null) ...[
                const SizedBox(height: 6),
                Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.s14_w400(color: colors.textColor).copyWith(height: 1.6),
                ),
              ],
              if (actionLabel != null && onAction != null) ...[
                SizedBox(height: actionIsText ? 10 : 22),
                if (actionIsText)
                  // The app's TextButton theme paints a SOLID primary button
                  // with white label, so a plain text action needs its own
                  // style: tinting the foreground alone left orange text on
                  // an orange block, i.e. a button with no readable label.
                  TextButton(
                    onPressed: onAction,
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(Colors.transparent),
                      foregroundColor: WidgetStateProperty.all(colors.primary),
                      overlayColor: WidgetStateProperty.all(colors.primary.withOpacity(0.08)),
                      elevation: WidgetStateProperty.all(0),
                      shadowColor: WidgetStateProperty.all(Colors.transparent),
                      padding: WidgetStateProperty.all(
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      ),
                      textStyle: WidgetStateProperty.all(
                        const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                    ),
                    child: Text(actionLabel!, style: TextStyle(color: colors.primary)),
                  )
                else
                  SizedBox(
                    height: 48,
                    child: FilledButton(
                      onPressed: onAction,
                      style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 28)),
                      child: Text(actionLabel!),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The animated picture: soft hills, small trees, a ground shadow that
/// breathes with the hero, twinkling sparkles, and a hero that moves in a
/// way that suits [kind] (magnifier sweeps, bell rings, heart pulses, ...).
class EmptyIllustration extends StatefulWidget {
  final EmptyKind kind;

  const EmptyIllustration({super.key, required this.kind});

  @override
  State<EmptyIllustration> createState() => _EmptyIllustrationState();
}

class _EmptyIllustrationState extends State<EmptyIllustration> with SingleTickerProviderStateMixin {
  static const double _w = 260;
  static const double _h = 190;

  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 4));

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

  String get _heroIcon => switch (widget.kind) {
        EmptyKind.search => AppIcons.search,
        EmptyKind.favourites => AppIcons.heartFill,
        EmptyKind.places => AppIcons.store,
        EmptyKind.offers => AppIcons.offer,
        EmptyKind.notifications => AppIcons.bell,
        EmptyKind.jobs => AppIcons.briefcase,
        EmptyKind.realEstate => AppIcons.building,
        EmptyKind.error => AppIcons.wifiOff,
        EmptyKind.generic => AppIcons.shapes,
      };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final ground = Theme.of(context).scaffoldBackgroundColor;
    return SizedBox(
      width: _w,
      height: _h,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = _c.value;
          final wave = math.sin(2 * math.pi * t);
          final float = wave * 6;

          // Hero motion by kind.
          double dx = 0, rot = 0, scale = 1;
          switch (widget.kind) {
            case EmptyKind.search:
              dx = wave * 16;
              rot = wave * 0.10;
            case EmptyKind.notifications:
              rot = t < 0.4 ? math.sin(2 * math.pi * t * 6) * 0.22 * (1 - t / 0.4) : 0;
            case EmptyKind.favourites:
              scale = 1 + 0.07 * math.max(0, math.sin(2 * math.pi * t * 2));
            case EmptyKind.error:
              dx = t < 0.25 ? math.sin(2 * math.pi * t * 8) * 4 * (1 - t / 0.25) : 0;
            case EmptyKind.offers:
              rot = wave * 0.12;
            case EmptyKind.jobs:
              rot = wave * 0.07;
              dx = wave * 5;
            case EmptyKind.realEstate:
              scale = 1 + 0.04 * wave;
            case EmptyKind.places:
            case EmptyKind.generic:
              break;
          }

          Widget tree(double left, double top, double size, double phase) {
            final sway = math.sin(2 * math.pi * (t + phase)) * 0.05;
            return Positioned(
              left: left,
              top: top,
              child: Transform.rotate(
                angle: sway,
                alignment: Alignment.bottomCenter,
                child: Column(
                  children: [
                    Container(
                      width: size,
                      height: size,
                      decoration: BoxDecoration(
                        color: colors.primaryLight,
                        borderRadius: BorderRadius.circular(size * 0.28),
                      ),
                    ),
                    Container(width: size * 0.14, height: size * 0.5, color: colors.primaryLight),
                  ],
                ),
              ),
            );
          }

          Widget sparkle(double left, double top, double size, double phase) {
            final o = (0.25 + 0.75 * math.max(0, math.sin(2 * math.pi * (t + phase)))).clamp(0.0, 1.0);
            return Positioned(
              left: left,
              top: top,
              child: Opacity(
                opacity: o,
                child: Transform.scale(
                  scale: 0.7 + 0.3 * o,
                  child: Container(
                    width: size,
                    height: size,
                    decoration: BoxDecoration(color: colors.secondary, shape: BoxShape.circle),
                  ),
                ),
              ),
            );
          }

          return Stack(
            clipBehavior: Clip.none,
            children: [
              // Hills + soft ground.
              Positioned.fill(
                child: CustomPaint(
                  painter: _HillsPainter(
                    far: colors.primarySoft,
                    near: colors.primaryLight.withOpacity(0.55),
                    ground: ground,
                  ),
                ),
              ),
              tree(26, 104, 16, 0),
              tree(214, 96, 18, 0.3),
              tree(168, 126, 28, 0.6),
              // Shadow breathes opposite to the float.
              Positioned(
                left: _w / 2 - 40 + dx * 0.6,
                top: 158,
                child: Opacity(
                  opacity: 0.55 - wave * 0.12,
                  child: Container(
                    width: 80 - wave * 8,
                    height: 11,
                    decoration: BoxDecoration(
                      color: colors.primaryLight,
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                ),
              ),
              sparkle(54, 30, 7, 0),
              sparkle(204, 44, 9, 0.33),
              sparkle(34, 80, 5, 0.66),
              // Hero.
              Positioned(
                left: _w / 2 - 52 + dx,
                top: 22 + float,
                child: Transform.rotate(
                  angle: rot,
                  child: Transform.scale(scale: scale, child: _Hero(icon: _heroIcon, magnifier: widget.kind == EmptyKind.search)),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Round "glass" disc with the kind's icon; a handle is added for search.
class _Hero extends StatelessWidget {
  final String icon;
  final bool magnifier;

  const _Hero({required this.icon, required this.magnifier});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SizedBox(
      width: 104,
      height: 128,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (magnifier)
            Positioned(
              left: 14,
              top: 74,
              child: Transform.rotate(
                angle: 0.62,
                child: Container(
                  width: 14,
                  height: 58,
                  decoration: BoxDecoration(
                    color: colors.primaryLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          Container(
            width: 104,
            height: 104,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.primaryLight,
              boxShadow: [BoxShadow(color: colors.primary.withOpacity(0.18), blurRadius: 18, offset: const Offset(0, 8))],
            ),
            padding: const EdgeInsets.all(9),
            child: Container(
              decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surface),
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 62,
                      height: 62,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: colors.primarySoft),
                    ),
                    AppIcon(icon, size: 34, color: colors.primary),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HillsPainter extends CustomPainter {
  final Color far;
  final Color near;
  final Color ground;

  _HillsPainter({required this.far, required this.near, required this.ground});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;

    final back = Path()
      ..moveTo(0, h * 0.78)
      ..cubicTo(w * 0.06, h * 0.30, w * 0.16, h * 0.20, w * 0.27, h * 0.52)
      ..cubicTo(w * 0.34, h * 0.42, w * 0.48, h * 0.36, w * 0.58, h * 0.50)
      ..cubicTo(w * 0.68, h * 0.26, w * 0.86, h * 0.10, w, h * 0.78)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(back, Paint()..color = far);

    final front = Path()
      ..moveTo(0, h * 0.80)
      ..cubicTo(w * 0.20, h * 0.58, w * 0.40, h * 0.62, w * 0.55, h * 0.66)
      ..cubicTo(w * 0.75, h * 0.72, w * 0.90, h * 0.60, w, h * 0.78)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(front, Paint()..color = near);

    // Ground fades the hills into the page.
    canvas.drawOval(Rect.fromLTWH(-w * 0.12, h * 0.74, w * 1.24, h * 0.7), Paint()..color = ground);
  }

  @override
  bool shouldRepaint(covariant _HillsPainter old) => old.far != far || old.near != near || old.ground != ground;
}
