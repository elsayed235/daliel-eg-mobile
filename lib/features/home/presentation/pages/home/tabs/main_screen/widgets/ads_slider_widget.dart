import 'package:auto_route/auto_route.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/main_screen/main_screen_imports.dart';
import 'package:flutter_tdd/features/profile/data/models/ad-model/ad_model.dart';

/// Sponsored banners. Ads are optional content: on failure / empty the slot
/// collapses instead of showing an error (the old version printed an English
/// "Loading" / "Some thing went wrong" text on the Arabic home screen).
class AdsSliderWidget extends StatelessWidget {
  final MainScreenController controller;

  const AdsSliderWidget({super.key, required this.controller});

  static const double _aspect = 2.3;

  void _open(BuildContext context, AdModel ad, int index) {
    if (ad.url != null && ad.url!.isNotEmpty) {
      Utilities.lunchUrl(ad.url!);
    } else if (ad.place?.id != null) {
      AutoRouter.of(context).push(PlaceDetailsRoute(id: ad.place!.id!, isMyPlace: false));
    } else if ((ad.img ?? '').isNotEmpty) {
      AutoRouter.of(context).push(ImageZoomRoute(images: [ad.img!], position: 0));
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width - 32;
    final height = width / _aspect;
    const radius = BorderRadius.all(Radius.circular(18));

    return RequesterConsumer<List<AdModel>>(
      requester: controller.adsRequester,
      successBuilder: (context, data, isLoading) {
        if (data.isEmpty) return const SizedBox.shrink();
        final colors = context.colors;
        return Padding(
          padding: const EdgeInsets.only(top: 10),
          child: SizedBox(
            height: height + 14,
            child: Swiper(
              itemCount: data.length,
              autoplay: data.length > 1,
              autoplayDelay: 4500,
              duration: 600,
              loop: data.length > 1,
              pagination: data.length > 1
                  ? SwiperPagination(
                      margin: EdgeInsets.zero,
                      builder: DotSwiperPaginationBuilder(
                        size: 6,
                        activeSize: 7,
                        space: 3,
                        color: colors.greyWhite,
                        activeColor: colors.primary,
                      ),
                    )
                  : null,
              itemBuilder: (context, index) {
                final ad = data[index];
                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Material(
                    color: colors.shimmerBase,
                    borderRadius: radius,
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => _open(context, ad, index),
                      child: CachedImage(
                        zoomImage: false,
                        haveRadius: false,
                        fit: BoxFit.cover,
                        width: width,
                        height: height,
                        url: ad.img ?? '',
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
      failureBuilder: (context, error, callback) => const SizedBox.shrink(),
      loadingBuilder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
        child: BaseShimmerWidget(child: SkeletonBox(width: width, height: height, radius: 18)),
      ),
    );
  }
}
