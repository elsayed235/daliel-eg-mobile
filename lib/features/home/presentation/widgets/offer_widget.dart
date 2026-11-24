import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';

class OfferWidget extends StatelessWidget {
  final OfferModel? model;
  final VoidCallback? onDelete;
  final double height;

  const OfferWidget({
    super.key,
    this.model,
    this.onDelete,
    this.height = 168,
  });

  void _open(BuildContext context) {
    final offer = model;
    if (offer == null) return;
    if (offer.placeId != null) {
      AutoRouter.of(context).push(PlaceDetailsRoute(id: offer.placeId!, isMyPlace: false));
    } else if (offer.img.isNotEmpty) {
      AutoRouter.of(context).push(ImageZoomRoute(images: [offer.img], position: 0));
    }
  }

  @override
  Widget build(BuildContext context) {
    final offer = model;
    if (offer == null) return const SizedBox.shrink();
    final colors = context.colors;
    final title = (offer.title ?? '').trim();
    final placeName = (offer.placeName ?? '').trim();

    return PressableScale(
      onTap: () => _open(context),
      semanticLabel: title.isEmpty ? placeName : title,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: SizedBox(
          height: height,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedImage(
                haveRadius: false,
                url: offer.img,
                fit: BoxFit.cover,
                height: height,
                width: MediaQuery.sizeOf(context).width,
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    stops: [0, 0.55, 1],
                    colors: [Color(0xD9000000), Color(0x40000000), Color(0x00000000)],
                  ),
                ),
              ),
              PositionedDirectional(
                top: 12,
                start: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(100)),
                  child: const AppIcon(AppIcons.tag, size: 14, color: Colors.white),
                ),
              ),
              PositionedDirectional(
                start: 14,
                end: 14,
                bottom: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (title.isNotEmpty)
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const AppTextStyle.s16_w700(color: Colors.white).copyWith(height: 1.35),
                      ),
                    if (placeName.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const AppIcon(AppIcons.store, size: 14, color: Colors.white70),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              placeName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const AppTextStyle.s12_w400(color: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              if (onDelete != null)
                PositionedDirectional(
                  top: 4,
                  end: 4,
                  child: IconButton(
                    onPressed: onDelete,
                    style: IconButton.styleFrom(backgroundColor: Colors.black38),
                    icon: const AppIcon(AppIcons.close, color: Colors.white, size: 20),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
