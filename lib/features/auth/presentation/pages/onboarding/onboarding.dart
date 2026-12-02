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
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/features/home/domain/requesters/get_cats_requester.dart';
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

  static Future<void> markSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kSeen, true);
  }

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _pager = PageController();
  int _page = 0;

  static const _pageCount = 3;

  /// The categories are fetched while the onboarding is on screen, so home
  /// already has them (and their artwork is in the image cache) by the time
  /// the user gets there. The same images are drawn in the illustration, so
  /// the first screen shows this city's real categories, not stock icons.
  final GetCatsRequester _cats = GetCatsRequester();

  @override
  void initState() {
    super.initState();
    _cats.setLoadingState();
    _cats.request().then((_) {
      if (!mounted) return;
      setState(() {});
      _precacheCategoryImages();
    });
  }

  void _precacheCategoryImages() {
    for (final cat in _categoryImages) {
      precacheImage(CachedNetworkImageProvider(cat), context).catchError((_) {});
    }
  }

  List<String> get _categoryImages => (_cats.data ?? const <CatModel>[])
      .map((c) => (c.img ?? "").trim())
      .where((img) => img.startsWith('http'))
      .take(6)
      .toList();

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
    // This page is shown over the router's own stack, so it has to be popped
    // from the root navigator. Rewriting the router stack underneath it (what
    // this used to do) left the onboarding sitting on top, which is why
    // neither "skip" nor "get started" appeared to do anything.
    final navigator = Navigator.of(context);
    // Point the router at home first, then pop this imperative route off the
    // top so home is what is revealed. Rewriting the router stack on its own
    // (what this used to do) left the onboarding sitting over it, which is
    // why neither "skip" nor "get started" appeared to do anything.
    getIt<AppRouter>().replaceAll([Home(initialIndex: 0)]);
    if (navigator.canPop()) navigator.pop();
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
                        child: Center(child: _Illustration(page: i, categoryImages: _categoryImages)),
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
                          backgroundColor: colors.primary,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 44),
                          padding: const EdgeInsets.symmetric(horizontal: 22),
                          shape: const StadiumBorder(),
                        ),
                        child: Text(
                          t.skip,
                          style: AppTextStyle.s14_w500(color: Colors.white).copyWith(fontWeight: FontWeight.w600),
                        ),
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

/// Layered onboarding scene: soft blobs and a ground shadow at the back, a
/// phone with page-specific UI in the middle, a character standing in front
/// of it, and props that carry each page's message (search / map / offers).
/// Only three colours are used: brand orange, ink and soft cream tints.
class _Illustration extends StatefulWidget {
  final int page;

  /// Real category artwork from the server, when it has arrived. Empty on a
  /// cold start or offline, and then the bundled icons are drawn instead.
  final List<String> categoryImages;

  const _Illustration({required this.page, this.categoryImages = const []});

  @override
  State<_Illustration> createState() => _IllustrationState();
}

class _IllustrationState extends State<_Illustration> with SingleTickerProviderStateMixin {
  late final AnimationController _float =
      AnimationController(vsync: this, duration: const Duration(seconds: 5))..repeat();

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  static const _cat = 'assets/icons/categories_color/';

  Widget _badge(BuildContext context, double size, String icon, {Color? bg}) {
    final colors = context.colors;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bg ?? colors.surface,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.10), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      alignment: Alignment.center,
      child: AppIcon(icon, size: size * 0.5, color: bg != null ? Colors.white : colors.primary),
    );
  }

  Widget _pill(double w, double h, Color c) =>
      Container(width: w, height: h, decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(100)));

  Widget _screen(BuildContext context, double w, double h) {
    final colors = context.colors;
    final bar = colors.greyWhite;
    switch (widget.page) {
      case 0:
        final cats = ['restaurant', 'health', 'bank', 'shopping', 'car', 'education'];
        return Column(children: [
          Container(
            height: h * 0.085,
            padding: EdgeInsets.symmetric(horizontal: w * 0.05),
            decoration: BoxDecoration(color: colors.background, borderRadius: BorderRadius.circular(100)),
            child: Row(children: [
              AppIcon(AppIcons.search, size: w * 0.09, color: colors.primary),
              SizedBox(width: w * 0.04),
              Expanded(child: _pill(double.infinity, h * 0.016, bar)),
            ]),
          ),
          SizedBox(height: h * 0.03),
          Row(children: [
            Container(
              width: w * 0.3,
              height: h * 0.06,
              decoration: BoxDecoration(color: colors.inverseSurface, borderRadius: BorderRadius.circular(100)),
            ),
            SizedBox(width: w * 0.04),
            _pill(w * 0.26, h * 0.06, colors.primarySoft),
            SizedBox(width: w * 0.04),
            _pill(w * 0.2, h * 0.06, colors.primarySoft),
          ]),
          SizedBox(height: h * 0.035),
          Expanded(
            flex: 5,
            child: GridView.count(
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: h * 0.025,
              crossAxisSpacing: w * 0.05,
              padding: EdgeInsets.zero,
              children: [
                for (var i = 0; i < cats.length; i++)
                  Container(
                    decoration: BoxDecoration(color: colors.primarySoft, borderRadius: BorderRadius.circular(w * 0.08)),
                    alignment: Alignment.center,
                    clipBehavior: Clip.antiAlias,
                    child: i < widget.categoryImages.length
                        // The city's own categories, straight from the API.
                        ? Padding(
                            padding: EdgeInsets.all(w * 0.03),
                            child: CachedImage(
                              url: widget.categoryImages[i],
                              fit: BoxFit.contain,
                              haveRadius: false,
                              zoomImage: false,
                              bgColor: Colors.transparent,
                              placeHolder: const SizedBox.shrink(),
                            ),
                          )
                        : AppIcon('$_cat${cats[i]}.svg', size: w * 0.17, color: colors.primary),
                  ),
              ],
            ),
          ),
          SizedBox(height: h * 0.03),
          for (var r = 0; r < 2; r++)
            Container(
              height: h * 0.1,
              margin: EdgeInsets.only(bottom: h * 0.02),
              padding: EdgeInsets.symmetric(horizontal: w * 0.04),
              decoration: BoxDecoration(color: colors.background, borderRadius: BorderRadius.circular(w * 0.07)),
              child: Row(children: [
                Container(width: h * 0.062, height: h * 0.062, decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle)),
                SizedBox(width: w * 0.04),
                Expanded(
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    _pill(double.infinity, h * 0.018, bar),
                    SizedBox(height: h * 0.012),
                    _pill(w * 0.3, h * 0.014, bar.withOpacity(0.7)),
                  ]),
                ),
              ]),
            ),
        ]);
      case 1:
        return Stack(children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(color: const Color(0xFFF5EEE0), borderRadius: BorderRadius.circular(w * 0.09)),
              child: CustomPaint(painter: _RoadsPainter(route: colors.primary)),
            ),
          ),
          Positioned(top: h * 0.1, left: w * 0.12, child: _badge(context, w * 0.2, AppIcons.store)),
          Positioned(top: h * 0.3, right: w * 0.1, child: _badge(context, w * 0.27, AppIcons.location, bg: colors.primary)),
          Positioned(top: h * 0.52, left: w * 0.26, child: _badge(context, w * 0.18, AppIcons.myLocation)),
          Positioned(
            left: w * 0.04,
            right: w * 0.04,
            bottom: h * 0.03,
            child: Container(
              height: h * 0.2,
              padding: EdgeInsets.all(w * 0.05),
              decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(w * 0.09)),
              child: Row(children: [
                Container(
                  width: h * 0.1,
                  height: h * 0.1,
                  decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: AppIcon(AppIcons.store, size: h * 0.05, color: colors.primary),
                ),
                SizedBox(width: w * 0.04),
                Expanded(
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    _pill(double.infinity, h * 0.022, bar),
                    SizedBox(height: h * 0.016),
                    Container(
                      width: w * 0.42,
                      height: h * 0.05,
                      decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(100)),
                    ),
                  ]),
                ),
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
                  borderRadius: BorderRadius.circular(w * 0.09),
                ),
                child: Row(children: [
                  if (i == 0)
                    Text(
                      '30%',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: w * 0.2,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    )
                  else
                    AppIcon(AppIcons.tag, size: w * 0.2, color: colors.primary),
                  SizedBox(width: w * 0.05),
                  Expanded(
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      _pill(double.infinity, h * 0.026, (i == 0 ? Colors.white : colors.primary).withOpacity(0.85)),
                      SizedBox(height: h * 0.02),
                      _pill(w * 0.3, h * 0.02, (i == 0 ? Colors.white : colors.primary).withOpacity(0.45)),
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
      final w = box.maxWidth * 0.74;
      final h = math.min(box.maxHeight * 0.78, w * 1.3);
      final pw = w * 0.54;
      final ph = h * 0.74;
      final personW = w * 0.34;
      return SizedBox(
        width: w,
        height: h,
        child: AnimatedBuilder(
          animation: _float,
          builder: (context, _) {
            final t = _float.value;
            final wave = math.sin(t * 2 * math.pi);
            double bob(double phase, [double amp = 6]) => math.sin(t * 2 * math.pi + phase) * amp;
            final skinPants = widget.page == 1 ? colors.inverseSurface : colors.primary;
            final shirt = widget.page == 1 ? colors.primary : colors.inverseSurface;
            final shoes = widget.page == 2 ? colors.primary : colors.inverseSurface;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                // --- back layer: blobs + dotted accent
                Positioned(
                  left: w * 0.04,
                  top: h * 0.06,
                  child: Container(
                    width: w * 0.92,
                    height: w * 0.92,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: colors.primary.withOpacity(0.07)),
                  ),
                ),
                Positioned(
                  right: -w * 0.02,
                  top: h * 0.02,
                  child: Container(
                    width: w * 0.36,
                    height: w * 0.36,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: colors.primary.withOpacity(0.08)),
                  ),
                ),
                Positioned(
                  left: 0,
                  top: h * 0.3,
                  child: CustomPaint(size: Size(w * 0.18, w * 0.3), painter: _DotsPainter(colors.primary.withOpacity(0.35))),
                ),
                // ground shadow
                Positioned(
                  left: w * 0.06,
                  right: w * 0.06,
                  bottom: h * 0.02,
                  child: Container(
                    height: h * 0.06,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: colors.primary.withOpacity(0.13),
                    ),
                  ),
                ),
                // ghost panels behind the phone (depth)
                Positioned(
                  left: w * 0.0,
                  bottom: h * 0.2,
                  child: Container(
                    width: w * 0.3,
                    height: h * 0.22,
                    decoration: BoxDecoration(
                      color: colors.surface.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(w * 0.05),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 16)],
                    ),
                  ),
                ),
                // --- phone
                Positioned(
                  left: w * 0.12,
                  bottom: h * 0.075 + bob(0, 3),
                  child: Container(
                    width: pw,
                    height: ph,
                    padding: EdgeInsets.all(pw * 0.055),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(pw * 0.15),
                      border: Border.all(color: colors.inverseSurface, width: 3.5),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 30, offset: const Offset(0, 14))],
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: KeyedSubtree(
                        key: ValueKey(widget.page),
                        child: _screen(context, pw * 0.89, ph - pw * 0.11),
                      ),
                    ),
                  ),
                ),
                // plant
                Positioned(
                  left: -w * 0.01,
                  bottom: h * 0.05,
                  child: CustomPaint(
                    size: Size(w * 0.14, h * 0.17),
                    painter: _PlantPainter(sway: wave, leaf: colors.primary, pot: colors.inverseSurface),
                  ),
                ),
                // --- page props (carry the message)
                if (widget.page == 2) ...[
                  Positioned(
                    left: w * 0.52,
                    bottom: h * 0.062,
                    child: CustomPaint(size: Size(w * 0.2, w * 0.2), painter: _CoinsPainter(colors.primary, colors.inverseSurface)),
                  ),
                ],
                if (widget.page == 1)
                  Positioned(
                    left: w * 0.5,
                    bottom: h * 0.07 + bob(1, 4).abs(),
                    child: CustomPaint(size: Size(w * 0.17, w * 0.24), painter: _PinPainter(colors.primary)),
                  ),
                // --- the character
                Positioned(
                  right: w * 0.0,
                  bottom: h * 0.05,
                  child: CustomPaint(
                    size: Size(personW, personW * 2.4),
                    painter: _PersonPainter(
                      t: t,
                      shirt: shirt,
                      pants: skinPants,
                      shoes: shoes,
                      accent: colors.primary,
                      skin: const Color(0xFFF0C4A0),
                      hair: const Color(0xFF2B2018),
                      pose: widget.page,
                    ),
                  ),
                ),
                // --- floating badges, each bobbing on its own phase
                ..._badges(context, w, h, bob),
              ],
            );
          },
        ),
      );
    });
  }

  List<Widget> _badges(BuildContext context, double w, double h, double Function(double, [double]) bob) {
    final colors = context.colors;
    final spec = switch (widget.page) {
      0 => [
          (AppIcons.search, 0.00, 0.06, 0.2, true),
          (AppIcons.location, 0.46, 0.0, 0.16, false),
          (AppIcons.heartFill, 0.84, 0.2, 0.14, false),
          (AppIcons.starFill, 0.78, 0.04, 0.11, false),
        ],
      1 => [
          (AppIcons.directions, 0.02, 0.08, 0.19, false),
          (AppIcons.myLocation, 0.8, 0.06, 0.15, true),
          (AppIcons.store, 0.52, 0.01, 0.14, false),
        ],
      _ => [
          (AppIcons.tag, 0.0, 0.08, 0.19, true),
          (AppIcons.starFill, 0.8, 0.07, 0.14, false),
          ('assets/icons/categories_color/gift.svg', 0.5, 0.0, 0.17, false),
          (AppIcons.heartFill, 0.84, 0.27, 0.12, false),
        ],
    };
    return [
      for (var i = 0; i < spec.length; i++)
        Positioned(
          left: w * spec[i].$2,
          top: h * spec[i].$3 + bob(i * 1.7),
          child: _badge(context, w * spec[i].$4, spec[i].$1, bg: spec[i].$5 ? colors.primary : null),
        ),
    ];
  }
}

/// Flat standing character on a 100 x 240 grid. One arm points / waves at the
/// phone (angle depends on [pose]); eyes blink, head bobs. Sleeves have an
/// [accent] cuff so it ties in with the brand colour.
class _PersonPainter extends CustomPainter {
  final double t;
  final Color shirt;
  final Color pants;
  final Color shoes;
  final Color accent;
  final Color skin;
  final Color hair;
  final int pose;

  _PersonPainter({
    required this.t,
    required this.shirt,
    required this.pants,
    required this.shoes,
    required this.accent,
    required this.skin,
    required this.hair,
    required this.pose,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 100, size.height / 240);
    final wave = math.sin(t * 2 * math.pi);
    Paint fill(Color c) => Paint()..color = c;
    Paint stroke(Color c, double w) => Paint()
      ..color = c
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final dark = Color.lerp(skin, const Color(0xFF8A4B35), 0.25)!;

    // Legs + crease, shoes with soles.
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(33, 140, 15, 88), const Radius.circular(7)), fill(pants));
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(52, 140, 15, 88), const Radius.circular(7)), fill(pants));
    canvas.drawLine(const Offset(40.5, 160), const Offset(40.5, 215), stroke(Colors.black.withOpacity(0.08), 1.4));
    canvas.drawLine(const Offset(59.5, 160), const Offset(59.5, 215), stroke(Colors.black.withOpacity(0.08), 1.4));
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(27, 222, 23, 12), const Radius.circular(6)), fill(shoes));
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(50, 222, 23, 12), const Radius.circular(6)), fill(shoes));
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(27, 231, 23, 4), const Radius.circular(2)), fill(Colors.white.withOpacity(0.85)));
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(50, 231, 23, 4), const Radius.circular(2)), fill(Colors.white.withOpacity(0.85)));

    // Hanging arm (viewer's right) with cuff + hand.
    canvas.drawLine(const Offset(68, 84), const Offset(76, 138), stroke(shirt, 12));
    canvas.drawLine(const Offset(75.2, 130), const Offset(76, 138), stroke(accent, 12.5));
    canvas.drawCircle(const Offset(76.8, 144), 6, fill(skin));

    // Torso, belt, pocket.
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(28, 70, 44, 80), const Radius.circular(16)), fill(shirt));
    canvas.drawRect(const Rect.fromLTWH(28, 142, 44, 8), fill(Colors.black.withOpacity(0.18)));
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(56, 96, 11, 12), const Radius.circular(3)), fill(Colors.white.withOpacity(0.14)));

    // Animated arm toward the phone (viewer's left).
    final shoulder = const Offset(32, 84);
    final base = switch (pose) {
      0 => 1.75,
      1 => 2.05,
      _ => 2.55,
    };
    final amp = pose == 2 ? 0.28 : 0.14;
    final theta = base + wave * amp;
    final dir = Offset(-math.sin(theta), math.cos(theta));
    final hand = shoulder + dir * 58;
    canvas.drawLine(shoulder, hand, stroke(shirt, 12));
    canvas.drawLine(hand - dir * 10, hand - dir * 2, stroke(accent, 12.5));
    canvas.drawCircle(hand + dir * 2, 6.5, fill(skin));

    // Neck + collar.
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(44, 56, 12, 20), const Radius.circular(5)), fill(skin));
    final collar = Path()
      ..moveTo(40, 71)
      ..lineTo(50, 86)
      ..lineTo(60, 71)
      ..lineTo(56, 69)
      ..lineTo(50, 77)
      ..lineTo(44, 69)
      ..close();
    canvas.drawPath(collar, fill(Colors.white.withOpacity(0.9)));

    // Head: ears, face, hair, brows, eyes, nose, smile.
    final headC = Offset(50, 40 + wave * 0.8);
    canvas.drawCircle(headC + const Offset(-22, 4), 4.2, fill(dark));
    canvas.drawCircle(headC + const Offset(22, 4), 4.2, fill(dark));
    canvas.drawCircle(headC, 22, fill(skin));
    final hairPath = Path()
      ..moveTo(headC.dx - 23, headC.dy - 1)
      ..quadraticBezierTo(headC.dx - 26, headC.dy - 30, headC.dx + 2, headC.dy - 27)
      ..quadraticBezierTo(headC.dx + 27, headC.dy - 28, headC.dx + 23, headC.dy - 1)
      ..quadraticBezierTo(headC.dx + 14, headC.dy - 15, headC.dx - 4, headC.dy - 12)
      ..quadraticBezierTo(headC.dx - 15, headC.dy - 10, headC.dx - 23, headC.dy - 1)
      ..close();
    canvas.drawPath(hairPath, fill(hair));
    final brow = stroke(hair, 1.8);
    canvas.drawLine(headC + const Offset(-11, -4), headC + const Offset(-5, -5), brow);
    canvas.drawLine(headC + const Offset(5, -5), headC + const Offset(11, -4), brow);
    final blink = (t > 0.62 && t < 0.67) ? 0.15 : 1.0;
    final eye = fill(const Color(0xFF2B2018));
    canvas.drawOval(Rect.fromCenter(center: headC + const Offset(-8, 2), width: 4.4, height: 5.6 * blink), eye);
    canvas.drawOval(Rect.fromCenter(center: headC + const Offset(8, 2), width: 4.4, height: 5.6 * blink), eye);
    canvas.drawLine(headC + const Offset(0, 4), headC + const Offset(-1.5, 9), stroke(dark, 1.6));
    final smile = Path()
      ..moveTo(headC.dx - 6, headC.dy + 12)
      ..quadraticBezierTo(headC.dx, headC.dy + 18, headC.dx + 6, headC.dy + 12);
    canvas.drawPath(smile, stroke(const Color(0xFF8A4B35), 2));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _PersonPainter old) => old.t != t || old.shirt != shirt || old.pants != pants || old.pose != pose;
}

/// Small potted plant whose leaves sway with [sway] (-1..1).
class _PlantPainter extends CustomPainter {
  final double sway;
  final Color leaf;
  final Color pot;

  _PlantPainter({required this.sway, required this.leaf, required this.pot});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final path = Path()
      ..moveTo(w * 0.2, h * 0.72)
      ..lineTo(w * 0.8, h * 0.72)
      ..lineTo(w * 0.7, h)
      ..lineTo(w * 0.3, h)
      ..close();
    canvas.drawPath(path, Paint()..color = pot);
    void leafAt(double angle, double len, double opacity) {
      canvas.save();
      canvas.translate(w * 0.5, h * 0.72);
      canvas.rotate(angle + sway * 0.06);
      final p = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(-w * 0.22, -len * 0.5, 0, -len)
        ..quadraticBezierTo(w * 0.22, -len * 0.5, 0, 0);
      canvas.drawPath(p, Paint()..color = leaf.withOpacity(opacity));
      canvas.restore();
    }

    leafAt(-0.6, h * 0.55, 0.55);
    leafAt(0.6, h * 0.5, 0.55);
    leafAt(0, h * 0.74, 0.9);
  }

  @override
  bool shouldRepaint(covariant _PlantPainter old) => old.sway != sway;
}

/// Stack of four coins.
class _CoinsPainter extends CustomPainter {
  final Color coin;
  final Color edge;

  _CoinsPainter(this.coin, this.edge);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final rim = Color.lerp(coin, Colors.black, 0.22)!;
    for (var i = 0; i < 4; i++) {
      final y = h * 0.82 - i * h * 0.17;
      final rect = Rect.fromLTWH(0, y - h * 0.1, w, h * 0.2);
      canvas.drawOval(rect.shift(Offset(0, h * 0.06)), Paint()..color = rim);
      canvas.drawOval(rect, Paint()..color = coin);
      canvas.drawOval(rect.deflate(w * 0.12), Paint()
        ..color = Colors.white.withOpacity(0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Standing map pin (circle head + tail) with a white centre.
class _PinPainter extends CustomPainter {
  final Color color;

  _PinPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final r = w * 0.5;
    final head = Offset(w * 0.5, r);
    final path = Path()
      ..addOval(Rect.fromCircle(center: head, radius: r))
      ..moveTo(w * 0.12, r * 1.45)
      ..quadraticBezierTo(w * 0.5, h * 1.02, w * 0.88, r * 1.45)
      ..close();
    canvas.drawShadow(path, Colors.black.withOpacity(0.35), 8, true);
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawCircle(head, r * 0.42, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// A small grid of dots used as a decorative accent behind the scene.
class _DotsPainter extends CustomPainter {
  final Color color;

  _DotsPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = color;
    for (var x = 0; x < 4; x++) {
      for (var y = 0; y < 6; y++) {
        canvas.drawCircle(Offset(x * size.width / 3.6 + 2, y * size.height / 5.6 + 2), 1.8, p);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RoadsPainter extends CustomPainter {
  final Color route;

  _RoadsPainter({required this.route});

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
    // Dashed route from the user's dot to the pin.
    final path = Path()
      ..moveTo(size.width * 0.35, size.height * 0.6)
      ..cubicTo(size.width * 0.5, size.height * 0.52, size.width * 0.3, size.height * 0.42, size.width * 0.72, size.height * 0.38);
    for (final m in path.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        canvas.drawPath(
          m.extractPath(d, d + 6),
          Paint()
            ..color = route
            ..strokeWidth = 2.6
            ..strokeCap = StrokeCap.round
            ..style = PaintingStyle.stroke,
        );
        d += 12;
      }
    }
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
