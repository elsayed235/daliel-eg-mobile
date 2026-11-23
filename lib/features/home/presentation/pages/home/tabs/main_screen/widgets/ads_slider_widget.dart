import 'package:auto_route/auto_route.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/main_screen/main_screen_imports.dart';
import 'package:flutter_tdd/features/profile/data/models/ad-model/ad_model.dart';

import '../../../../../../../../res.dart';

class AdsSliderWidget extends StatelessWidget {
  final MainScreenController controller;

  const AdsSliderWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer<List<AdModel>>(
      requester: controller.adsRequester,
      successBuilder: (context, data, isLoading) {
        return Visibility(
          visible: data.isNotEmpty,
          child: Container(
            height: 130,
            margin: const EdgeInsets.only(bottom: 10),
            child: Swiper(
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: InkWell(
                    onTap: () {
                      if (data[index].url != null) {
                        Utilities.lunchUrl(data[index].url!);
                      } else if (data[index].place != null) {
                        AutoRouter.of(context).push(PlaceDetailsRoute(id: data[index].place!.id!, isMyPlace: false));
                      } else {
                        AutoRouter.of(context).push(ImageZoomRoute(images: [data[index].img??''], position: index));
                      }
                    },
                    child: CachedImage(
                      zoomImage: false,
                      haveRadius: true,
                      borderRadius: BorderRadius.circular(10).r,
                      fit: BoxFit.fill,
                      url: data[index].img??'',
                      placeHolder: Center(child: Image.asset(Res.logo, width: 50, height: 50)),
                      bgColor: context.colors.greyWhite,
                    ),
                  ),
                );
              },
              autoplay: true,
              duration: 800,
              itemCount: data.length,
            ),
          ),
        );
      },
      failureBuilder: (context, error, callback) {
        return const Text(
          "Some thing went wrong please try again",
          style: AppTextStyle.s12_w600(
            color: Colors.black,
          ),
        );
      },
      loadingBuilder: (context) {
        return const Text("Loading");
      },
    );
  }
}
