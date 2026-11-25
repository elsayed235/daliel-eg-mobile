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
        const SizedBox(height: 2),
        _PromoStrip(onTap: onOpenOffers),
        const SizedBox(height: 10),
        const _AdsCarousel(),
        const SizedBox(height: 2),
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
  static const _count = 3;

  // Starts far from 0 so it can loop forever in both directions.
  final PageController _ticker = PageController(initialPage: _count * 1000);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_ticker.hasClients) return;
      // One composited scroll step: no rebuilds, so no jank.
      _ticker.nextPage(duration: const Duration(milliseconds: 650), curve: Curves.easeInOutCubicEmphasized);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ticker.dispose();
    super.dispose();
  }

  static const _red = Color(0xFFE5322D);

  Widget _chip(Color bg, Widget child) => Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: child,
      );

  /// Three different looks (not one style with different words).
  Widget _slide(BuildContext context, int i) {
    final colors = context.colors;
    switch (i) {
      case 0: // offers: brand orange, red flame
        return _shell(
          key: const ValueKey(0),
          bg: colors.primary,
          children: [
            _chip(Colors.white, const AppIcon(AppIcons.fire, size: 16, color: _red)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'خصومات حتى 50% على مطاعم مدينتك',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.s13_w500(color: Colors.white).copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        );
      case 1: // discover: ink with an orange "new" tag
        return _shell(
          key: const ValueKey(1),
          bg: colors.inverseSurface,
          children: [
            _chip(colors.primary.withOpacity(0.2), AppIcon(AppIcons.location, size: 16, color: colors.primary)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'اكتشف أماكن جديدة بالقرب منك',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.s13_w500(color: Colors.white).copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(100)),
              child: Text('جديد', style: AppTextStyle.s11_w500(color: Colors.white).copyWith(fontWeight: FontWeight.w700)),
            ),
          ],
        );
      default: // add business: soft cream with an action chip
        return _shell(
          key: const ValueKey(2),
          bg: colors.primarySoft,
          border: colors.primary.withOpacity(0.35),
          children: [
            _chip(colors.primary, const AppIcon(AppIcons.storeAdd, size: 15, color: Colors.white)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'أضف نشاطك التجاري مجاناً',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.s13_w500(color: colors.primaryDeep).copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            AppIcon(AppIcons.chevronForward, size: 16, color: colors.primaryDeep),
          ],
        );
    }
  }

  Widget _shell({required Key key, required Color bg, Color? border, required List<Widget> children}) => Container(
        key: key,
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: border == null ? null : Border.all(color: border),
        ),
        child: Row(children: children),
      );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: GestureDetector(
        onTap: widget.onTap,
        child: SizedBox(
          height: 44,
          child: PageView.builder(
            scrollDirection: Axis.vertical,
            controller: _ticker,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => RepaintBoundary(
              child: AnimatedBuilder(
                animation: _ticker,
                builder: (context, child) {
                  // Fade + tiny scale as a slide leaves / arrives.
                  double page = index.toDouble();
                  if (_ticker.hasClients && _ticker.position.haveDimensions) page = _ticker.page ?? page;
                  final d = (page - index).abs().clamp(0.0, 1.0);
                  return Opacity(
                    opacity: 1 - d * 0.7,
                    child: Transform.scale(scale: 1 - d * 0.04, child: child),
                  );
                },
                child: _slide(context, index % _count),
              ),
            ),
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
  // Ads are about places (not products): restaurants, cafés, gyms, clinics...
  static const _ads = [
    _Ad('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=700&h=1050&q=70',
        'أشهى مطاعم مدينتك', 'خصومات حتى 30% على أفضل المطاعم', 'شوف المطاعم'),
    _Ad('https://images.unsplash.com/photo-1554118811-1e0d58224f24?auto=format&fit=crop&w=700&h=1050&q=70',
        'كافيهات تستاهل تجربها', 'أجواء هادية وقهوة مميزة قريبة منك', 'اكتشف الكافيهات'),
    _Ad('https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&w=700&h=1050&q=70',
        'جيم ونوادي رياضية', 'اشتراكات بعروض خاصة على النوادي', 'شوف النوادي'),
    _Ad('https://images.unsplash.com/photo-1629909613654-28e377c37b09?auto=format&fit=crop&w=700&h=1050&q=70',
        'عيادات ومراكز طبية', 'احجز عند أفضل الأطباء حواليك', 'تصفّح العيادات'),
    _Ad('https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=700&h=1050&q=70',
        'فنادق وأماكن إقامة', 'إقامة مريحة بأسعار مناسبة', 'اكتشف الآن'),
  ];

  // Starts in the middle of a huge range so it scrolls forever either way.
  final PageController _pager = PageController(viewportFraction: 0.68, initialPage: _ads.length * 1000);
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
      final next = _page.round() + 1;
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
    final width = MediaQuery.sizeOf(context).width;
    // Portrait card (about 2:3, like the reference ad), narrower than before.
    final height = (width * 0.68) * 1.4;
    return Column(
      children: [
        SizedBox(
          height: height,
          child: PageView.builder(
            controller: _pager,
            itemBuilder: (context, i) {
              final d = (_page - i).abs().clamp(0.0, 1.0);
              final scale = 1 - d * 0.1;
              return Transform.scale(
                scale: scale,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1.5),
                  child: _AdCard(ad: _ads[i % _ads.length]),
                ),
              );
            },
          ),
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
      borderRadius: BorderRadius.circular(AppRadius.md),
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
            start: 14,
            end: 14,
            bottom: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  ad.title,
                  maxLines: 2,
                  style: AppTextStyle.s16_w700(color: Colors.white).copyWith(height: 1.25),
                ),
                const SizedBox(height: 6),
                Text(
                  ad.subtitle,
                  maxLines: 2,
                  style: AppTextStyle.s13_w500(color: Colors.white.withOpacity(0.85)).copyWith(height: 1.4),
                ),
                const SizedBox(height: 12),
                Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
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

