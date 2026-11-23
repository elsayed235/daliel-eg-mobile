import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/core/widgets/shimmers/text_shimmer.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/main_screen/widgets/hot_deal_custom_paint.dart';

class OfferShimmer extends StatelessWidget {
  const OfferShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 10.h,
      ),
      alignment: AlignmentDirectional.bottomStart,
      height: 190,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          color: context.colors.greyWhite.withOpacity(0.1),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: context.colors.selectedCard,
            width: 2,
          )),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextShimmer(
            lineWidthPercent: .9,
          ),
          SizedBox(
            height: 10,
          ),
          TextShimmer(
            lineWidthPercent: .4,
          ),
        ],
      ),
    );
  }
}
