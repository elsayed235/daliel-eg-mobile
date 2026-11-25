import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

/// Marketing block under the search bar: a slim promo strip that rotates its
/// message, a big image carousel of ads, and a seasonal event banner.
///
/// The content is static for now (there is no API for it yet); each list
/// below is the single place to swap for server data later.
class HomePromoSection extends StatelessWidget {
  final VoidCallback onOpenOffers;

  const HomePromoSection({super.key, required this.onOpenOffers});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 4),
        _PromoStrip(onTap: onOpenOffers),
        const SizedBox(height: 14),
        const _AdsCarousel(),
        const SizedBox(height: 14),
        _EventBanner(onTap: onOpenOffers),
        const SizedBox(height: 6),
      ],
    );
  }
}

// ----------------------------------------------------------------- strip

class _PromoStrip extends StatefulWidget {
  final VoidCallback onTap;

  const _PromoStrip({required this.onTap});

  @override
  State<_PromoStrip> createState() => _PromoStripState();
}

class _PromoStripState extends State<_PromoStrip> {
  // (icon, text) – swap for API data.
  static const _slides = [
    (AppIcons.fire, 'خصومات حتى 50% على مطاعم مدينتك'),
    (AppIcons.location, 'اكتشف أماكن جديدة بالقرب منك'),
    (AppIcons.storeAdd, 'أضف نشاطك التجاري مجاناً'),
  ];

  int _i = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (mounted) setState(() => _i = (_i + 1) % _slides.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final slide = _slides[_i];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(AppRadius.pill)),
          child: Row(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 380),
                  switchInCurve: Curves.easeOutCubic,
                  transitionBuilder: (child, a) => FadeTransition(
                    opacity: a,
                    child: SlideTransition(
                      position: Tween(begin: const Offset(0, 0.5), end: Offset.zero).animate(a),
                      child: child,
                    ),
                  ),
                  child: Row(
                    key: ValueKey(_i),
                    children: [
                      AppIcon(slide.$1, size: 18, color: Colors.white),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          slide.$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.s13_w500(color: Colors.white).copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Row(
                children: [
                  for (var d = 0; d < _slides.length; d++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      width: d == _i ? 14 : 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(d == _i ? 1 : 0.5),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------- carousel

class _Ad {
  final String image;
  final String title;
  final String subtitle;
  final String cta;

  const _Ad(this.image, this.title, this.subtitle, this.cta);
}

class _AdsCarousel extends StatefulWidget {
  const _AdsCarousel();

  @override
  State<_AdsCarousel> createState() => _AdsCarouselState();
}

class _AdsCarouselState extends State<_AdsCarousel> {
  static const _ads = [
    _Ad('https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?auto=format&fit=crop&w=900&q=70',
        'خصم 30% على التجميل', 'منتجات العناية والجمال من أفضل المحلات', 'تصفّح العروض'),
    _Ad('https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?auto=format&fit=crop&w=900&q=70',
        'اشتري 2 والثالث هدية', 'عروض نهاية الأسبوع في متاجر مدينتك', 'اكتشف الآن'),
    _Ad('https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=900&q=70',
        'وجبات عائلية بأسعار مميزة', 'أفضل المطاعم والكافيهات حواليك', 'شوف المطاعم'),
    _Ad('https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&w=900&q=70',
        'تسوّق من مدينتك', 'دعم المحلات القريبة منك وتوفير أكتر', 'ابدأ التسوق'),
  ];

  final PageController _pager = PageController(viewportFraction: 0.84);
  double _page = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pager.addListener(() {
      if (_pager.hasClients && _pager.position.haveDimensions) {
        setState(() => _page = _pager.page ?? 0);
      }
    });
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || !_pager.hasClients) return;
      final next = (_page.round() + 1) % _ads.length;
      _pager.animateToPage(next, duration: const Duration(milliseconds: 600), curve: Curves.easeOutCubic);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final width = MediaQuery.sizeOf(context).width;
    final height = (width * 0.84) * 0.92;
    return Column(
      children: [
        SizedBox(
          height: height,
          child: PageView.builder(
            controller: _pager,
            itemCount: _ads.length,
            itemBuilder: (context, i) {
              final d = (_page - i).abs().clamp(0.0, 1.0);
              final scale = 1 - d * 0.06;
              return Transform.scale(
                scale: scale,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: _AdCard(ad: _ads[i]),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < _ads.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: _page.round() == i ? 18 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: _page.round() == i ? colors.primary : colors.greyWhite,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _AdCard extends StatelessWidget {
  final _Ad ad;

  const _AdCard({required this.ad});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: colors.shimmerBase),
          CachedImage(url: ad.image, fit: BoxFit.cover, haveRadius: false, zoomImage: false),
          // Bottom scrim so the copy stays readable on any photo.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x00000000), Color(0x00000000), Color(0xCC111111)],
                stops: [0, 0.45, 1],
              ),
            ),
          ),
          PositionedDirectional(
            top: 14,
            end: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.35),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text('إعلان', style: AppTextStyle.s11_w500(color: Colors.white)),
            ),
          ),
          PositionedDirectional(
            start: 18,
            end: 18,
            bottom: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  ad.title,
                  maxLines: 2,
                  style: AppTextStyle.s18_w700(color: Colors.white).copyWith(height: 1.25),
                ),
                const SizedBox(height: 6),
                Text(
                  ad.subtitle,
                  maxLines: 2,
                  style: AppTextStyle.s13_w500(color: Colors.white.withOpacity(0.85)).copyWith(height: 1.4),
                ),
                const SizedBox(height: 14),
                Container(
                  height: 38,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(100)),
                  child: Text(
                    ad.cta,
                    style: AppTextStyle.s13_w500(color: Colors.white).copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------- event

class _EventBanner extends StatefulWidget {
  final VoidCallback onTap;

  const _EventBanner({required this.onTap});

  @override
  State<_EventBanner> createState() => _EventBannerState();
}

class _EventBannerState extends State<_EventBanner> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          widget.onTap();
        },
        child: Container(
          height: 68,
          clipBehavior: Clip.antiAlias,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(color: colors.secondary, borderRadius: BorderRadius.circular(AppRadius.lg)),
          child: Stack(
            children: [
              // Decorative circles for a bit of depth.
              PositionedDirectional(
                start: -24,
                top: -28,
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.22)),
                ),
              ),
              PositionedDirectional(
                end: 70,
                bottom: -34,
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.16)),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('عروض الجمعة الصفراء', style: AppTextStyle.s16_w700(color: colors.inverseSurface)),
                        const SizedBox(height: 2),
                        Text(
                          'خصومات كل يوم في محلات مدينتك',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.s12_w500(color: colors.inverseSurface.withOpacity(0.75)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    height: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(color: colors.inverseSurface, borderRadius: BorderRadius.circular(100)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedBuilder(
                          animation: _pulse,
                          builder: (context, _) => Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color.lerp(const Color(0xFFFF6B5B), Colors.white, _pulse.value * 0.35),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text('متاح الآن', style: AppTextStyle.s12_w500(color: Colors.white).copyWith(fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
