import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/core/widgets/shimmers/text_shimmer.dart';

class PlaceItemShimmer extends StatelessWidget {
  final bool? allWidth;

  final bool? canFavourite;

  const PlaceItemShimmer({super.key, this.allWidth, this.canFavourite});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: allWidth == null ? MediaQuery.of(context).size.width * 0.6 : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              BaseShimmerWidget(
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 140,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              if (canFavourite == null)
                Container(
                  margin: const EdgeInsets.all(5).r,
                  padding: const EdgeInsets.all(10).r,
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(.1),
                    shape: BoxShape.circle,
                  ),
                  child: BaseShimmerWidget(
                    child: Icon(
                      Icons.favorite_outlined,
                      color: context.colors.white,
                    ),
                  ),
                )
            ],
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Row(
              children: [
                const TextShimmer(lineWidthPercent: 0.4),
                const Spacer(),
                const TextShimmer(lineWidthPercent: 0.1),
                BaseShimmerWidget(
                  child: Icon(Icons.star, color: context.colors.gold),
                ),
              ],
            ),
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.only(bottom: 7, top: 12).r,
            child: Row(
              children: [
                const TextShimmer(lineWidthPercent: 0.2),
                const Spacer(),
                const TextShimmer(lineWidthPercent: 0.15),
                const SizedBox(width: 5),
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(.1),
                    shape: BoxShape.circle,
                  ),
                  child: BaseShimmerWidget(
                    child: Icon(
                      Icons.location_on_outlined,
                      color: context.colors.primary,
                    ),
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
