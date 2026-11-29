import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/features/profile/data/models/ad-model/ad_model.dart';

/// What a banner does when tapped. One helper for every banner slot so the
/// strip, the carousel and the sponsored slider all behave the same.
///
/// The dashboard decides the behaviour:
/// * a banner tied to a place opens that place's details inside the app;
/// * a banner with a link shows a preview first (the user sees where they are
///   about to go, and the banner's own title, before leaving the app);
/// * a banner with neither just opens the image full screen.
class AdActions {
  AdActions._();

  static Future<void> open(BuildContext context, AdModel ad) async {
    switch (ad.action) {
      case AdAction.place:
        AutoRouter.of(context)
            .push(PlaceDetailsRoute(id: ad.targetPlaceId!, isMyPlace: false));
      case AdAction.link:
        final confirmed = await _showLinkPreview(context, ad);
        if (confirmed == true) Utilities.lunchUrl(ad.url!.trim());
      case AdAction.none:
        if ((ad.img ?? '').isNotEmpty) {
          AutoRouter.of(context)
              .push(ImageZoomRoute(images: [ad.img!], position: 0));
        }
    }
  }

  static Future<bool?> _showLinkPreview(BuildContext context, AdModel ad) {
    return showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      // The banner image plus a title and two buttons can run past the default
      // sheet height on a short screen, which overflowed the bottom. The sheet
      // sizes itself to its content now, up to most of the screen, and scrolls
      // past that.
      isScrollControlled: true,
      backgroundColor: context.colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (sheetContext) => _AdLinkPreview(ad: ad),
    );
  }
}

class _AdLinkPreview extends StatelessWidget {
  final AdModel ad;

  const _AdLinkPreview({required this.ad});

  /// "https://www.example.com/offers?x=1" → "example.com", which is the part
  /// that tells the user whether they trust the destination.
  String get _host {
    final uri = Uri.tryParse(ad.url!.trim());
    final host = uri?.host ?? '';
    return host.startsWith('www.') ? host.substring(4) : host;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: size.height * 0.85),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // No grabber here: the app's bottom-sheet theme already draws one
            // (`showDragHandle: true`), and this sheet used to add a second
            // one right under it.
            if ((ad.img ?? '').isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                child: CachedImage(
                  url: ad.img!,
                  width: width,
                  // Wide crop: enough to recognise the banner without pushing
                  // the buttons off a small screen.
                  height: (width - 40) / 1.9,
                  fit: BoxFit.cover,
                  haveRadius: false,
                  zoomImage: false,
                  bgColor: colors.shimmerBase,
                ),
              ),
            if ((ad.title ?? '').trim().isNotEmpty) ...[
              const SizedBox(height: 14),
              Text(
                ad.title!.trim(),
                style: AppTextStyle.s16_w700(color: colors.ink)
                    .copyWith(height: 1.35),
              ),
            ],
            if ((ad.description ?? '').trim().isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                ad.description!.trim(),
                style: AppTextStyle.s14_w400(color: colors.grey600).copyWith(height: 1.5),
              ),
            ],
            const SizedBox(height: 12),
            // The destination host, so leaving the app is never a surprise.
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: colors.offWhite,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Row(
                children: [
                  AppIcon(AppIcons.globe, size: 17, color: colors.primaryDeep),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _host.isEmpty ? ad.url!.trim() : _host,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textDirection: TextDirection.ltr,
                      style: AppTextStyle.s13_w500(color: colors.ink),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AppTextButton.minCustom(
              onPressed: () => Navigator.of(context).pop(true),
              text: t.ad_open_link,
              bgColor: colors.primary,
              txtColor: Colors.white,
            ),
            const SizedBox(height: 8),
            AppTextButton.minCustom(
              onPressed: () => Navigator.of(context).pop(false),
              text: t.cancel,
              bgColor: colors.offWhite,
              txtColor: colors.ink,
            ),
          ],
        ),
      ),
    );
  }
}
