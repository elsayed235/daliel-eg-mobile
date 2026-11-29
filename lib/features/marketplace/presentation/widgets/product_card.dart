import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/helpers/relative_date.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_model/product_model.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/presentation/widgets/product_price.dart';
import 'package:flutter_tdd/res.dart';

/// Grid card for one listing: photo on top, then price, title and the
/// location line. Same card language as the home place cards (24dp radius,
/// hairline border, soft shadow) so the marketplace does not look bolted on.
class ProductCard extends StatelessWidget {
  final ProductDetailsModel item;
  final VoidCallback onTap;

  /// Null hides the heart (the seller's own list does not need it).
  final VoidCallback? onFavourite;

  const ProductCard({
    super.key,
    required this.item,
    required this.onTap,
    this.onFavourite,
  });

  /// Rough height of a card, for the loading skeleton only.
  ///
  /// Real cards hug their content (the grid is a masonry one), because a fixed
  /// cell height left a visible hole under every listing whose title was short
  /// or that carried no location line.
  static const double textHeight = 78;

  static double heightFor(double cardWidth) => cardWidth + textHeight;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final product = item.product;
    return PressableScale(
      onTap: onTap,
      semanticLabel: product.name,
      child: Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(color: colors.borderColor),
          boxShadow: [
            BoxShadow(color: colors.shadowColor, blurRadius: 14, offset: const Offset(0, 5)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Photo(item: item, onFavourite: onFavourite),
            Padding(
                padding: const EdgeInsets.fromLTRB(12, 9, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Price on one side, the date on the other, so the block
                    // uses the whole card width instead of hugging one edge.
                    Row(
                      children: [
                        Expanded(child: ProductPriceText(product: product)),
                        _PostedLabel(product: product),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s13_w500(color: colors.ink).copyWith(height: 1.25),
                    ),
                    const SizedBox(height: 5),
                    _MetaLine(item: item),
                  ],
                ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Photo extends StatelessWidget {
  final ProductDetailsModel item;
  final VoidCallback? onFavourite;

  const _Photo({required this.item, this.onFavourite});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 6, 6, 0),
      child: AspectRatio(
        aspectRatio: 1,
        child: ClipRRect(
          // The photo sits 6 inside the 24dp card, so its top corners stay
          // concentric with it while the bottom ones tighten into the text.
          borderRadius: const BorderRadius.all(Radius.circular(AppRadius.xl - 6)).copyWith(
            bottomLeft: const Radius.circular(AppRadius.md),
            bottomRight: const Radius.circular(AppRadius.md),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedImage(
                url: item.cover,
                fit: BoxFit.cover,
                haveRadius: false,
                zoomImage: false,
                bgColor: colors.primarySoft,
                placeHolder: const ProductImageFallback(),
              ),
              // Auction wins the badge slot; otherwise say new / used, which
              // is the first thing anyone buying second-hand looks for.
              PositionedDirectional(
                top: 8,
                start: 8,
                child: Builder(builder: (context) {
                  final product = item.product;
                  final highlighted = product.isAuction || product.isNew;
                  return _Badge(
                    label: product.isAuction
                        ? Translate.of(context).market_auction
                        : product.isNew
                            ? Translate.of(context).market_condition_new
                            : Translate.of(context).market_condition_used,
                    bg: highlighted ? colors.primary : colors.surface.withOpacity(0.92),
                    fg: highlighted ? Colors.white : colors.ink,
                  );
                }),
              ),
              if (onFavourite != null)
                PositionedDirectional(
                  top: 6,
                  end: 6,
                  child: _HeartButton(
                    isFav: item.product.isFav,
                    onTap: onFavourite!,
                  ),
                ),
              // Sold, or taken down by its owner or by moderation.
              if (item.product.isSold)
                ColoredBox(
                  color: Colors.black.withOpacity(0.45),
                  child: Center(
                    child: _Badge(
                      label: Translate.of(context).market_sold,
                      bg: colors.surface,
                      fg: colors.ink,
                    ),
                  ),
                )
              else if (!item.product.isActive)
                ColoredBox(color: Colors.black.withOpacity(0.35)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Small date next to the price. Empty until the server sends a creation
/// date, and then it simply disappears rather than leaving a gap.
class _PostedLabel extends StatelessWidget {
  final ProductModel product;

  const _PostedLabel({required this.product});

  @override
  Widget build(BuildContext context) {
    final posted = (product.creationDate ?? '').trim();
    if (posted.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 6),
      child: Text(
        RelativeDate.format(posted, context),
        maxLines: 1,
        style: AppTextStyle.s10_w500(color: context.colors.textColor)
            .copyWith(fontWeight: FontWeight.w400),
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  final ProductDetailsModel item;

  const _MetaLine({required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final product = item.product;
    final place =
        (product.address ?? product.place?.location ?? product.place?.name ?? '').trim();
    // Every card draws this line, so a listing with no address does not leave
    // a hole where the other cards have text. Department first, then the date
    // it was posted.
    final department = (product.subDepartment ?? product.mainDepartment ?? '').trim();
    final posted = (product.creationDate ?? '').trim();
    final seller = product.sellerName;
    late final String icon;
    late final String text;
    if (place.isNotEmpty) {
      icon = AppIcons.location;
      text = place;
    } else if (department.isNotEmpty) {
      icon = AppIcons.tag;
      text = department;
    } else if (seller.isNotEmpty) {
      icon = AppIcons.person;
      text = seller;
    } else if (posted.isNotEmpty) {
      icon = AppIcons.clock;
      text = RelativeDate.format(posted, context);
    } else {
      icon = AppIcons.tag;
      text = '';
    }
    if (text.isEmpty) return const SizedBox.shrink();
    return Row(
      children: [
        AppIcon(icon, size: 13, color: colors.textColor),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.s11_w400(color: colors.textColor),
          ),
        ),
      ],
    );
  }
}

/// Small pill used for the condition / auction / sold markers on a card.
class _Badge extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _Badge({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(AppRadius.pill)),
      child: Text(
        label,
        style: AppTextStyle.s10_w500(color: fg).copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}

/// Favourite toggle on a listing card.
class _HeartButton extends StatelessWidget {
  final bool isFav;
  final VoidCallback onTap;

  const _HeartButton({required this.isFav, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.surface.withOpacity(0.92),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 32,
          height: 32,
          child: Center(
            child: AppIcon(
              isFav ? AppIcons.heartFill : AppIcons.heart,
              size: 16,
              color: isFav ? colors.error : colors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

/// Drawn stand-in for a listing with no photo: a parcel with a price tag, in
/// the brand palette. A grey icon made those listings look broken; this reads
/// as "no photo yet" and still looks like part of the app.
class ProductImageFallback extends StatelessWidget {
  final double padding;

  /// Set it where the parent gives loose constraints (a fixed-size thumbnail,
  /// for instance); left null the drawing fills whatever box it is given.
  final double? size;

  const ProductImageFallback({super.key, this.padding = 18, this.size});

  @override
  Widget build(BuildContext context) {
    final art = Padding(
      padding: EdgeInsets.all(padding),
      child: SvgPicture.asset(Res.noProductImage, fit: BoxFit.contain),
    );
    return ColoredBox(
      color: context.colors.primarySoft,
      child: size == null ? art : SizedBox(width: size, height: size, child: art),
    );
  }
}
