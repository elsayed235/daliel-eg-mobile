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
  static const _count = 4;

  // Starts far from 0 so it can loop forever in both directions.
  final PageController _ticker = PageController(initialPage: _count * 1000 + 3);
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
        width: 26,
        height: 26,
        decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: child,
      );

  /// Three different looks (not one style with different words).
  Widget _slide(BuildContext context, int i) {
    final colors = context.colors;
    switch (i) {
      case 3: // wide image banner
        return Container(
          key: const ValueKey(3),
          height: 40,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppRadius.pill)),
          // The banner is ~9.2:1, so filling a 40dp strip stretches it only ~6% and never crops.
          child: Image.asset('assets/images/ads/ad_strip.webp', fit: BoxFit.fill, width: double.infinity, height: 40),
        );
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
      case 1: // discover: clean white with an orange "new" tag
        return _shell(
          key: const ValueKey(1),
          bg: colors.surface,
          border: colors.borderColor,
          children: [
            _chip(colors.primarySoft, AppIcon(AppIcons.location, size: 16, color: colors.primary)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'اكتشف أماكن جديدة بالقرب منك',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.s13_w500(color: colors.ink).copyWith(fontWeight: FontWeight.w700),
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
        height: 40,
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
          height: 40,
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

/// An ad is just a picture (no text or buttons), bright and airy.
class _Ad {
  final String image;
  final bool isAsset;

  const _Ad(this.image) : isAsset = false;

  const _Ad.asset(this.image) : isAsset = true;
}

class _AdsCarousel extends StatefulWidget {
  const _AdsCarousel();

  @override
  State<_AdsCarousel> createState() => _AdsCarouselState();
}

class _AdsCarouselState extends State<_AdsCarousel> {
  // Ads are about places (restaurant, cafe, gym, clinic, hotel); picture only.
  static const _ads = [
    _Ad.asset('assets/images/ads/ad_poster.webp'),
    _Ad('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=700&h=1050&q=70'),
    _Ad('https://images.unsplash.com/photo-1554118811-1e0d58224f24?auto=format&fit=crop&w=700&h=1050&q=70'),
    _Ad('https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&w=700&h=1050&q=70'),
    _Ad('https://images.unsplash.com/photo-1629909613654-28e377c37b09?auto=format&fit=crop&w=700&h=1050&q=70'),
    _Ad('https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=700&h=1050&q=70'),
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
    final height = (width * 0.68) * 1.5; // 2:3 like the poster
    return Column(
      children: [
        SizedBox(
          height: height + 20,
          child: PageView.builder(
            clipBehavior: Clip.none,
            controller: _pager,
            itemBuilder: (context, i) {
              final d = (_page - i).abs().clamp(0.0, 1.0);
              final scale = 1 - d * 0.1;
              return Transform.scale(
                scale: scale,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(1.5, 0, 1.5, 20),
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
    final radius = BorderRadius.circular(AppRadius.lg);
    // Hairline + soft shadow so an all-white poster still reads as a card.
    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: colors.borderColor, width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: colors.shimmerBase),
            ad.isAsset
                ? Image.asset(ad.image, fit: BoxFit.cover)
                : CachedImage(url: ad.image, fit: BoxFit.cover, haveRadius: false, zoomImage: false),
          ],
        ),
      ),
    );
  }
}
