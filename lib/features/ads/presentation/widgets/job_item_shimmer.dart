import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/core/widgets/shimmers/text_shimmer.dart';

class JobItemShimmer extends StatelessWidget {
  const JobItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 25),
      separatorBuilder: (context, index) => Gaps.vGap10,
      itemBuilder: (BuildContext context, int index) {
        return Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
              color: context.colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: context.colors.greyWhite.withOpacity(0.1)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                   BaseShimmerWidget(
                      child: Container(
                    height: 15, width: 15,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2),
                            color: context.colors.slightDeepGray
                        ),
                  ) ),
                  Gaps.hGap15,
                    BaseShimmerWidget(
                  child: Container(
                  height: 25, width: 15,
                      decoration: BoxDecoration(
                       color: context.colors.slightDeepGray,
                        borderRadius: BorderRadius.circular(2)
                      ),
                  ) ),
                ],
              ),
              const FittedBox(
                child: TextShimmer(
                  lineWidthPercent: 0.5,
                ),
              ),
              Gaps.vGap10,
              const FittedBox(
                child: TextShimmer(
                  lineWidthPercent: 5
                ),
              ),
              Gaps.vGap8,
              const Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  FittedBox(
                    child: TextShimmer(
                      lineWidthPercent: 0.2,
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
      itemCount: 5,
    );
  }
}
