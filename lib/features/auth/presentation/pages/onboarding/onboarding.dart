import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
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

  static const _pages = [
    _PageSpec(
      hero: AppIcons.location,
      orbit: [
        'assets/icons/categories_color/restaurant.svg',
        'assets/icons/categories_color/health.svg',
        'assets/icons/categories_color/bank.svg',
        'assets/icons/categories_color/shopping.svg',
        'assets/icons/categories_color/car.svg',
        'assets/icons/categories_color/education.svg',
      ],
    ),
    _PageSpec(
      hero: AppIcons.map,
      orbit: [AppIcons.myLocation, AppIcons.directions, AppIcons.location, AppIcons.search, AppIcons.store],
    ),
    _PageSpec(
      hero: AppIcons.offer,
      orbit: [AppIcons.tag, AppIcons.heartFill, AppIcons.starFill, 'assets/icons/categories_color/gift.svg', AppIcons.fire],
    ),
  ];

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
    AutoRouter.of(context).replaceAll([Home(initialIndex: 0)]);
  }

  void _next() {
    if (_page == _pages.length - 1) {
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
    final last = _page == _pages.length - 1;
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
                      itemCount: _pages.length,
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
                        child: Center(child: _Illustration(spec: _pages[i])),
                      ),
                    ),
                    PositionedDirectional(
                      top: 8,
                      end: 12,
                      child: AnimatedOpacity(
                        opacity: last ? 0 : 1,
                        duration: const Duration(milliseconds: 200),
                        child: TextButton(
                          onPressed: last ? null : _finish,
                          style: TextButton.styleFrom(
                            backgroundColor: colors.surface,
                            foregroundColor: colors.ink,
                            disabledBackgroundColor: colors.surface,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            minimumSize: const Size(0, 38),
                          ),
                          child: Text(t.skip, style: AppTextStyle.s13_w500(color: colors.ink)),
                        ),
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
                  _Dots(count: _pages.length, index: _page),
                  const SizedBox(height: 22),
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
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: AppRadius.buttonHeight,
                    child: FilledButton(
                      onPressed: _next,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Text(last ? t.get_started : t.next, key: ValueKey(last)),
                      ),
                    ),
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

class _PageSpec {
  final String hero;
  final List<String> orbit;

  const _PageSpec({required this.hero, required this.orbit});
}

/// Big orange disc with soft rings and small icon discs orbiting it, gently
/// floating.
class _Illustration extends StatefulWidget {
  final _PageSpec spec;

  const _Illustration({required this.spec});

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

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return LayoutBuilder(builder: (context, box) {
      final size = math.min(box.maxWidth, box.maxHeight) * 0.86;
      final c = size / 2;
      final orbitR = size * 0.38;
      final items = widget.spec.orbit;
      return SizedBox(
        width: size,
        height: size,
        child: AnimatedBuilder(
          animation: _float,
          builder: (context, _) {
            final t = _float.value * 2 * math.pi;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                // Soft rings.
                for (final r in [0.5, 0.38, 0.26])
                  Positioned(
                    left: c - size * r,
                    top: c - size * r,
                    child: Container(
                      width: size * r * 2,
                      height: size * r * 2,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.primary.withOpacity(r == 0.26 ? 0.10 : 0.05),
                        border: Border.all(color: colors.primary.withOpacity(0.10)),
                      ),
                    ),
                  ),
                // Centre disc.
                Positioned(
                  left: c - size * 0.15,
                  top: c - size * 0.15 + math.sin(t) * 4,
                  child: Container(
                    width: size * 0.3,
                    height: size * 0.3,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.primary,
                      boxShadow: [
                        BoxShadow(color: colors.primary.withOpacity(0.35), blurRadius: 30, offset: const Offset(0, 12)),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: AppIcon(widget.spec.hero, size: size * 0.13, color: Colors.white),
                  ),
                ),
                // Orbiting icon discs, each bobbing on its own phase.
                for (var i = 0; i < items.length; i++)
                  () {
                    final angle = -math.pi / 2 + i * 2 * math.pi / items.length;
                    final bob = math.sin(t + i) * 5;
                    final d = size * (i.isEven ? 0.17 : 0.14);
                    return Positioned(
                      left: c + orbitR * math.cos(angle) - d / 2,
                      top: c + orbitR * math.sin(angle) - d / 2 + bob,
                      child: Container(
                        width: d,
                        height: d,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: colors.surface,
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, 6)),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: AppIcon(items[i], size: d * (items[i].contains('categories_color') ? 0.56 : 0.46), color: colors.primary),
                      ),
                    );
                  }(),
              ],
            );
          },
        ),
      );
    });
  }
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
