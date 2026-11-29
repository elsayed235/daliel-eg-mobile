import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/features/home/data/models/ad_section_model/ad_section_model.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/main_screen/main_screen_imports.dart';
import 'package:flutter_tdd/features/home/domain/ad_tracking.dart';
import 'package:flutter_tdd/features/home/presentation/widgets/ad_actions.dart';
import 'package:flutter_tdd/features/profile/data/models/ad-model/ad_model.dart';

/// The home banner block, entirely driven by the dashboard (`ListAdSections`).
///
/// The app does not decide which slots exist or in what order — it draws
/// whatever sections the server sends, in the order it sends them, picking a
/// layout from each section's type:
///
/// * `department` → the slim strip under the search bar
/// * `main`       → the big poster carousel
/// * `secondary`  → a wide banner row under the other two
///
/// A slot switched off in the dashboard simply is not in the response, so
/// hiding, re-ordering or adding a slot never needs an app release. All of
/// this used to be hardcoded, down to the image files.
class HomePromoSection extends StatelessWidget {
  final MainScreenController controller;

  const HomePromoSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer<List<AdSectionModel>>(
      requester: controller.adSectionsRequester,
      successBuilder: (context, data, isLoading) {
        // A slot that is on but has nothing scheduled draws nothing.
        final sections = data.where((e) => e.hasAds).toList();
        if (sections.isEmpty) return const SizedBox.shrink();
        return Column(
          children: [
            for (final section in sections) _AdSection(section: section),
          ],
        );
      },
      // Ads are optional content: on failure the block disappears rather than
      // printing an error on the home screen.
      failureBuilder: (context, error, callback) => const SizedBox.shrink(),
      // Banners are decoration, not content: a big placeholder block is the
      // first thing you would see on opening the app, which looks heavier
      // than the banners themselves. The strip simply appears when it loads.
      loadingBuilder: (context) => const SizedBox.shrink(),
    );
  }
}

/// Picks the layout for one slot and puts its optional heading above it.
class _AdSection extends StatelessWidget {
  final AdSectionModel section;

  const _AdSection({required this.section});

  @override
  Widget build(BuildContext context) {
    final Widget body = switch (section.type) {
      AdPlacements.department => _AdStrip(ads: section.ads),
      AdPlacements.secondary => _WideAdsRow(ads: section.ads),
      // Anything else (including a slot type this build predates) gets the
      // poster carousel, which is the safe general-purpose layout.
      _ => _AdsCarousel(ads: section.ads),
    };

    final title = section.title.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Text(
              title,
              style: AppTextStyle.s16_w700(color: context.colors.ink).copyWith(height: 1.2),
            ),
          ),
        body,
        const SizedBox(height: 4),
      ],
    );
  }
}

// ------------------------------------------------------------------- strip

/// Full-width image strip that rotates through its banners.
class _AdStrip extends StatefulWidget {
  final List<AdModel> ads;

  const _AdStrip({required this.ads});

  @override
  State<_AdStrip> createState() => _AdStripState();
}

class _AdStripState extends State<_AdStrip> {
  static const double height = 40;

  late final PageController _ticker;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Starts far from 0 so it can loop forever in both directions.
    _ticker = PageController(initialPage: widget.ads.length * 1000);
    if (widget.ads.length > 1) {
      _timer = Timer.periodic(const Duration(seconds: 4), (_) {
        if (!mounted || !_ticker.hasClients) return;
        // One composited scroll step: no rebuilds, so no jank.
        _ticker.nextPage(
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeInOutCubicEmphasized,
        );
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: SizedBox(
        height: height,
        child: PageView.builder(
          scrollDirection: Axis.vertical,
          controller: _ticker,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final ad = widget.ads[index % widget.ads.length];
            return RepaintBoundary(
              child: AnimatedBuilder(
                animation: _ticker,
                builder: (context, child) {
                  // Fade + tiny scale as a slide leaves / arrives.
                  double page = index.toDouble();
                  if (_ticker.hasClients && _ticker.position.haveDimensions) {
                    page = _ticker.page ?? page;
                  }
                  final d = (page - index).abs().clamp(0.0, 1.0);
                  return Opacity(
                    opacity: 1 - d * 0.7,
                    child: Transform.scale(scale: 1 - d * 0.04, child: child),
                  );
                },
                child: _StripSlide(ad: ad),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _StripSlide extends StatelessWidget {
  final AdModel ad;

  const _StripSlide({required this.ad});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final title = (ad.title ?? '').trim();
    return GestureDetector(
      onTap: () {
        AdTracking.click(ad.id);
        AdActions.open(context, ad);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: SizedBox(
          height: _AdStripState.height,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: colors.primarySoft),
              // Strips are wide artwork (~9:1); filling the 40dp bar stretches
              // them only a few percent and never crops the message.
              CachedImage(
                url: ad.img ?? '',
                fit: BoxFit.fill,
                haveRadius: false,
                zoomImage: false,
                bgColor: Colors.transparent,
                // No artwork yet: fall back to the banner's own title so the
                // slot still says something useful.
                placeHolder: title.isEmpty
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          children: [
                            AppIcon(AppIcons.offer, size: 16, color: colors.primaryDeep),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.s13_w500(color: colors.primaryDeep)
                                    .copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- carousel

/// Portrait poster carousel: picture only, with the neighbouring cards
/// peeking in so it reads as a list.
class _AdsCarousel extends StatefulWidget {
  final List<AdModel> ads;

  const _AdsCarousel({required this.ads});

  @override
  State<_AdsCarousel> createState() => _AdsCarouselState();
}

class _AdsCarouselState extends State<_AdsCarousel> {
  static const double viewport = 0.68;

  /// 2:3, like the posters the dashboard uploads.
  static const double ratio = 1.5;

  late final PageController _pager;
  double _page = 0;
  Timer? _timer;

  bool get _loops => widget.ads.length > 1;

  @override
  void initState() {
    super.initState();
    // Middle of a huge range so it scrolls forever either way.
    _pager = PageController(
      viewportFraction: viewport,
      initialPage: _loops ? widget.ads.length * 1000 : 0,
    );
    _page = _pager.initialPage.toDouble();
    _pager.addListener(() {
      if (_pager.hasClients && _pager.position.haveDimensions) {
        setState(() => _page = _pager.page ?? _page);
      }
    });
    if (_loops) {
      _timer = Timer.periodic(const Duration(seconds: 5), (_) {
        if (!mounted || !_pager.hasClients) return;
        _pager.animateToPage(
          _page.round() + 1,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOutCubic,
        );
      });
    }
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
    final height = (width * viewport) * ratio;
    return SizedBox(
      height: height + 2,
      child: PageView.builder(
        clipBehavior: Clip.none,
        controller: _pager,
        // A single banner should not scroll away into empty space.
        physics: _loops ? null : const NeverScrollableScrollPhysics(),
        itemCount: _loops ? null : 1,
        itemBuilder: (context, i) {
          final d = (_page - i).abs().clamp(0.0, 1.0);
          return Transform.scale(
            scale: 1 - d * 0.1,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(1.5, 0, 1.5, 2),
              child: _AdCard(
                ad: widget.ads[i % widget.ads.length],
                radius: AppRadius.lg,
              ),
            ),
          );
        },
      ),
    );
  }
}

// --------------------------------------------------------------- wide row

/// The bottom slot: wide landscape banners in a horizontal list. Deliberately
/// a different shape from the tall posters above, so two active slots never
/// look like the same block repeated.
class _WideAdsRow extends StatelessWidget {
  final List<AdModel> ads;

  const _WideAdsRow({required this.ads});

  /// 16:7 — wide enough to read as a strip, tall enough for artwork.
  static const double ratio = 16 / 7;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context).width;
    final single = ads.length == 1;
    // One banner fills the width; several peek so the row reads as scrollable.
    final cardWidth = single ? screen - 32 : screen * 0.82;
    final height = cardWidth / ratio;
    return SizedBox(
      height: height + 12,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: single ? const NeverScrollableScrollPhysics() : null,
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
        itemCount: ads.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) => SizedBox(
          width: cardWidth,
          child: _AdCard(ad: ads[index], radius: AppRadius.lg),
        ),
      ),
    );
  }
}

class _AdCard extends StatefulWidget {
  final AdModel ad;
  final double radius;

  const _AdCard({required this.ad, required this.radius});

  @override
  State<_AdCard> createState() => _AdCardState();
}

class _AdCardState extends State<_AdCard> {
  @override
  void initState() {
    super.initState();
    // Counted once per banner per session, not per rebuild.
    AdTracking.impression(widget.ad.id);
  }

  @override
  Widget build(BuildContext context) {
    final ad = widget.ad;
    final colors = context.colors;
    final shape = BorderRadius.circular(widget.radius);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {
        AdTracking.click(ad.id);
        AdActions.open(context, ad);
      },
      child: Container(
        // Hairline + soft shadow so an all-white poster still reads as a card.
        decoration: BoxDecoration(
          borderRadius: shape,
          border: Border.all(color: colors.borderColor, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: shape,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: colors.shimmerBase),
              CachedImage(
                url: ad.imageFor(isDark: isDark),
                fit: BoxFit.cover,
                haveRadius: false,
                zoomImage: false,
                bgColor: Colors.transparent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
