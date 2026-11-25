import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// First-launch onboarding: three pages (discover / map / offers), each an
/// illustration built from the app's own icons over a white card with the
/// copy and a pill button. Shown once; see [Onboarding.shouldShow].
class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  static const _kSeen = 'onboarding_seen_v1';

  static Future<bool> shouldShow() async {
    final prefs = await SharedPreferences.getInstance();
    return !(prefs.getBool(_kSeen) ?? false);
  }

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _pager = PageController();
  int _page = 0;

  static const _pageCount = 3;

  @override
  void dispose() {
    _pager.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    HapticFeedback.lightImpact();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(Onboarding._kSeen, true);
    if (!mounted) return;
    // This page is pushed with a plain Navigator route, so go through the
    // app router directly instead of looking it up from this context.
    getIt<AppRouter>().replaceAll([Home(initialIndex: 0)]);
  }

  void _next() {
    if (_page == _pageCount - 1) {
      _finish();
    } else {
      HapticFeedback.selectionClick();
      _pager.nextPage(duration: const Duration(milliseconds: 420), curve: Curves.easeOutQuint);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final titles = [t.onb_title_1, t.onb_title_2, t.onb_title_3];
    final descs = [t.onb_desc_1, t.onb_desc_2, t.onb_desc_3];
    final last = _page == _pageCount - 1;
    final bottom = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (Theme.of(context).brightness == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(statusBarColor: Colors.transparent, systemNavigationBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: colors.background,
        body: Column(
          children: [
            // ---- illustration area
            Expanded(
              child: SafeArea(
                bottom: false,
                child: Stack(
                  children: [
                    PageView.builder(
                      controller: _pager,
                      itemCount: _pageCount,
                      onPageChanged: (i) => setState(() => _page = i),
                      itemBuilder: (context, i) => AnimatedBuilder(
                        animation: _pager,
                        builder: (context, child) {
                          // Parallax: the illustration drifts and fades with the swipe.
                          double delta = 0;
                          if (_pager.hasClients && _pager.position.haveDimensions) {
                            delta = (_pager.page ?? _page.toDouble()) - i;
                          }
                          return Opacity(
                            opacity: (1 - delta.abs() * 0.8).clamp(0.0, 1.0),
                            child: Transform.translate(offset: Offset(delta * 60, 0), child: child),
                          );
                        },
                        child: Center(child: _Illustration(page: i)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // ---- copy card
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(24, 28, 24, 20 + bottom),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 30, offset: const Offset(0, -8))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    transitionBuilder: (child, a) => FadeTransition(
                      opacity: a,
                      child: SlideTransition(
                        position: Tween(begin: const Offset(0, 0.15), end: Offset.zero).animate(a),
                        child: child,
                      ),
                    ),
                    child: Column(
                      key: ValueKey(_page),
                      children: [
                        Text(
                          titles[_page],
                          textAlign: TextAlign.center,
                          style: AppTextStyle.s24_w700(color: colors.ink).copyWith(height: 1.3),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 66,
                          child: Text(
                            descs[_page],
                            textAlign: TextAlign.center,
                            maxLines: 3,
                            style: AppTextStyle.s14_w400(color: colors.textColor).copyWith(height: 1.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      TextButton(
                        onPressed: _finish,
                        style: TextButton.styleFrom(
                          foregroundColor: colors.textColor,
                          minimumSize: const Size(64, 48),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                        child: Text(t.skip, style: AppTextStyle.s14_w500(color: colors.textColor)),
                      ),
                      Expanded(child: _Dots(count: _pageCount, index: _page)),
                      GestureDetector(
                        onTap: _next,
                        behavior: HitTestBehavior.opaque,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 280),
                          curve: Curves.easeOutCubic,
                          height: 52,
                          width: last ? 132 : 52,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 180),
                            child: last
                                ? Text(
                                    t.get_started,
                                    key: const ValueKey('go'),
                                    style: AppTextStyle.s15_w500(color: Colors.white)
                                        .copyWith(fontWeight: FontWeight.w600),
                                  )
                                : const AppIcon(AppIcons.arrowForward,
                                    key: ValueKey('arrow'), size: 22, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A phone mock-up (content changes per page) standing on a soft ground
/// shadow, with small badges floating around it.
class _Illustration extends StatefulWidget {
  final int page;

  const _Illustration({required this.page});

  @override
  State<_Illustration> createState() => _IllustrationState();
}

class _IllustrationState extends State<_Illustration> with SingleTickerProviderStateMixin {
  late final AnimationController _float =
      AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  static const _cat = 'assets/icons/categories_color/';

  Widget _badge(BuildContext context, double size, String icon, {bool colored = false, Color? bg}) {
    final colors = context.colors;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bg ?? colors.surface,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      alignment: Alignment.center,
      child: AppIcon(icon, size: size * 0.5, color: bg != null ? Colors.white : colors.primary),
    );
  }

  Widget _screen(BuildContext context, double w, double h) {
    final colors = context.colors;
    final bar = colors.greyWhite;
    switch (widget.page) {
      case 0:
        final cats = ['restaurant', 'health', 'bank', 'shopping', 'car', 'education'];
        return Column(children: [
          Container(
            height: h * 0.07,
            decoration: BoxDecoration(color: bar, borderRadius: BorderRadius.circular(100)),
          ),
          SizedBox(height: h * 0.04),
          Expanded(
            child: GridView.count(
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: h * 0.025,
              crossAxisSpacing: w * 0.05,
              padding: EdgeInsets.zero,
              children: [
                for (final c in cats)
                  Container(
                    decoration: BoxDecoration(color: colors.primarySoft, borderRadius: BorderRadius.circular(w * 0.07)),
                    alignment: Alignment.center,
                    child: AppIcon('$_cat$c.svg', size: w * 0.15, color: colors.primary),
                  ),
              ],
            ),
          ),
          SizedBox(height: h * 0.02),
          Container(height: h * 0.05, decoration: BoxDecoration(color: bar, borderRadius: BorderRadius.circular(100))),
        ]);
      case 1:
        return Stack(children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(color: const Color(0xFFF5EEE0), borderRadius: BorderRadius.circular(w * 0.08)),
              child: CustomPaint(painter: _RoadsPainter()),
            ),
          ),
          Positioned(top: h * 0.14, left: w * 0.18, child: _badge(context, w * 0.2, AppIcons.store)),
          Positioned(top: h * 0.34, right: w * 0.12, child: _badge(context, w * 0.26, AppIcons.location, bg: colors.primary)),
          Positioned(top: h * 0.5, left: w * 0.3, child: _badge(context, w * 0.17, AppIcons.myLocation)),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: h * 0.15,
              padding: EdgeInsets.all(w * 0.05),
              decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(w * 0.08)),
              child: Row(children: [
                Container(width: h * 0.08, height: h * 0.08, decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle)),
                SizedBox(width: w * 0.04),
                Expanded(child: Container(height: h * 0.03, decoration: BoxDecoration(color: bar, borderRadius: BorderRadius.circular(100)))),
              ]),
            ),
          ),
        ]);
      default:
        return Column(children: [
          for (var i = 0; i < 3; i++) ...[
            Expanded(
              child: Container(
                padding: EdgeInsets.all(w * 0.05),
                decoration: BoxDecoration(
                  color: i == 0 ? colors.primary : colors.primarySoft,
                  borderRadius: BorderRadius.circular(w * 0.08),
                ),
                child: Row(children: [
                  AppIcon(i == 0 ? AppIcons.fire : AppIcons.tag, size: w * 0.2, color: i == 0 ? Colors.white : colors.primary),
                  SizedBox(width: w * 0.05),
                  Expanded(
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(height: h * 0.025, width: double.infinity, decoration: BoxDecoration(color: (i == 0 ? Colors.white : colors.primary).withOpacity(0.85), borderRadius: BorderRadius.circular(100))),
                      SizedBox(height: h * 0.02),
                      Container(height: h * 0.02, width: w * 0.3, decoration: BoxDecoration(color: (i == 0 ? Colors.white : colors.primary).withOpacity(0.45), borderRadius: BorderRadius.circular(100))),
                    ]),
                  ),
                ]),
              ),
            ),
            if (i < 2) SizedBox(height: h * 0.03),
          ],
        ]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return LayoutBuilder(builder: (context, box) {
      final size = math.min(box.maxWidth, box.maxHeight) * 0.92;
      final pw = size * 0.46;
      final ph = size * 0.8;
      return SizedBox(
        width: size,
        height: size,
        child: AnimatedBuilder(
          animation: _float,
          builder: (context, _) {
            final t = _float.value * 2 * math.pi;
            double bob(double phase) => math.sin(t + phase) * 6;
            final badges = switch (widget.page) {
              0 => [(AppIcons.location, 0.02, 0.14, 0.2), (AppIcons.heartFill, 0.80, 0.30, 0.17), (AppIcons.starFill, 0.04, 0.62, 0.15)],
              1 => [(AppIcons.directions, 0.02, 0.20, 0.19), (AppIcons.search, 0.82, 0.12, 0.16), (AppIcons.location, 0.80, 0.62, 0.19)],
              _ => [(AppIcons.tag, 0.02, 0.18, 0.19), (AppIcons.starFill, 0.82, 0.22, 0.16), (AppIcons.heartFill, 0.04, 0.64, 0.16)],
            };
            return Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // Soft backdrop disc and ground shadow.
                Container(
                  width: size * 0.86,
                  height: size * 0.86,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: colors.primary.withOpacity(0.07)),
                ),
                Positioned(
                  bottom: size * 0.02,
                  child: Container(
                    width: size * 0.62,
                    height: size * 0.07,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: colors.primary.withOpacity(0.14),
                    ),
                  ),
                ),
                // The phone.
                Transform.translate(
                  offset: Offset(0, bob(0) * 0.5),
                  child: Container(
                    width: pw,
                    height: ph,
                    padding: EdgeInsets.all(pw * 0.06),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(pw * 0.16),
                      border: Border.all(color: colors.ink.withOpacity(0.85), width: 3),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.10), blurRadius: 28, offset: const Offset(0, 14))],
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: KeyedSubtree(
                        key: ValueKey(widget.page),
                        child: _screen(context, pw * 0.88, ph - pw * 0.12),
                      ),
                    ),
                  ),
                ),
                for (var i = 0; i < badges.length; i++)
                  Positioned(
                    left: size * badges[i].$2,
                    top: size * badges[i].$3 + bob(i * 1.7),
                    child: _badge(context, size * badges[i].$4, badges[i].$1),
                  ),
              ],
            );
          },
        ),
      );
    });
  }
}

class _RoadsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white
      ..strokeWidth = size.width * 0.05
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(0, size.height * 0.3), Offset(size.width, size.height * 0.2), p);
    canvas.drawLine(Offset(size.width * 0.3, 0), Offset(size.width * 0.5, size.height), p);
    canvas.drawLine(Offset(0, size.height * 0.7), Offset(size.width, size.height * 0.6), p);
    final g = Paint()..color = const Color(0xFFDDEBD0);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.58, size.height * 0.05, size.width * 0.3, size.height * 0.1), const Radius.circular(8)),
      g,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Dots extends StatelessWidget {
  final int count;
  final int index;

  const _Dots({required this.count, required this.index});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutQuint,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == index ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == index ? colors.primary : colors.greyWhite,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
          ),
      ],
    );
  }
}
