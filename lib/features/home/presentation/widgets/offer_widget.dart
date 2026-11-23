import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';

class OfferWidget extends StatelessWidget {
  final OfferModel? model;
  final VoidCallback? onDelete;

  const OfferWidget({
    super.key,
    this.model,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (model?.placeId == null) {
          if (model?.img != null) {
            AutoRouter.of(context).push(ImageZoomRoute(images: [model?.img ?? ""], position: 0));
          }
        } else {
          AutoRouter.of(context).push(PlaceDetailsRoute(id: model!.placeId!, isMyPlace: false));
        }
      },
      child: Stack(
        children: [
          CachedImage(
            borderColor: Colors.grey.withOpacity(0.3),
            haveRadius: true,
            borderRadius: BorderRadius.circular(15),
            url: model!.img,
            fit: BoxFit.cover,
            height: 160,
            width: MediaQuery.of(context).size.width,
          ),
          Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              alignment: AlignmentDirectional.bottomStart,
              height: 160,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.9),
                    Colors.black.withOpacity(0.5),
                    Colors.transparent,
                    Colors.transparent,
                    Colors.transparent,
                  ],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    model?.title ?? "",
                    style: AppTextStyle.s14_w500(color: context.colors.white).copyWith(
                      overflow: TextOverflow.ellipsis,
                      height: 1.7,
                    ),
                  ),
                  // Gaps.vGap8,
                  // if (model?.placeName != null)
                  //   Text(
                  //     model?.placeName ?? "",
                  //     style: AppTextStyle.s12_w600(color: context.colors.white),
                  //   ),
                ],
              )),
          Visibility(
            visible: onDelete != null,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              alignment: AlignmentDirectional.topEnd,
              child: InkWell(
                onTap: onDelete,
                child: Icon(
                  Icons.clear,
                  color: context.colors.white,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
