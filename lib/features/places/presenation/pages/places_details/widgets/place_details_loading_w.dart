part of 'place_details_w_imports.dart';

class PlaceDetailsLoadingW extends StatelessWidget {
  const PlaceDetailsLoadingW({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.white,
      body: ListView(
        children: [
          // BaseShimmerWidget(child: IconButton(
          //   onPressed: () => AutoRouter.of(context).maybePop(true),
          //   icon: Icon(
          //     Icons.arrow_back,
          //     size: 22,
          //     color: context.colors.primary,
          //   ),
          // )),
          BaseShimmerWidget(
            child: Stack(
              children: [
                const SizedBox(
                  height: 192,
                  child: CachedImage(
                    url: "",
                    fit: BoxFit.cover,
                  ),
                ),
                IconButton(
                  onPressed: () => AutoRouter.of(context).pop(),
                  icon: Icon(
                    Icons.arrow_back,
                    size: 22,
                    color: context.colors.primary,
                  ),
                )
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
            child: Column(
              children: [
                const TextShimmer(
                  lineWidthPercent: .5,
                ),
                const TextShimmer(
                  lineWidthPercent: .7,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          BaseShimmerWidget(
                            child: Icon(
                              Icons.access_time,
                              color: context.colors.primary,
                              size: 25,
                            ),
                          ),
                          const TextShimmer(
                            lineWidthPercent: .2,
                          ),
                          const TextShimmer(
                            lineWidthPercent: .4,
                          ),
                          const Spacer(),
                        ],
                      ),
                      Gaps.vGap8,
                      Row(
                        children: [
                          BaseShimmerWidget(
                            child: Icon(
                              Icons.visibility_outlined,
                              size: 25,
                              color: context.colors.primary,
                            ),
                          ),
                          Gaps.hGap5,
                          const TextShimmer(
                            lineWidthPercent: .1,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: MediaQuery.of(context).size.height * .06,
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: context.colors.greyWhite,
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: const TextShimmer(lineWidthPercent: .2)),
                Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: context.colors.greyWhite,
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: const TextShimmer(lineWidthPercent: .2)),
                Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: context.colors.greyWhite,
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: const TextShimmer(lineWidthPercent: .2)),
                Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: context.colors.greyWhite,
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: const TextShimmer(lineWidthPercent: .2)),
              ],
            ),
          ),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Dimens.dp24).r,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const TextShimmer(
                          lineWidthPercent: .1,
                        ),
                        Gaps.vGap12,
                        RatingBarIndicator(
                          itemSize: 15,
                          itemCount: 5,
                          rating: 5,
                          unratedColor: context.colors.greyWhite,
                          itemPadding: const EdgeInsets.symmetric(horizontal: 1.2),
                          itemBuilder: (context, _) {
                            return BaseShimmerWidget(
                              child: Icon(
                                Icons.star,
                                color: context.colors.greyWhite,
                                size: 20,
                              ),
                            );
                          },
                        ),
                        Gaps.vGap5,
                        Row(
                          children: [
                            const TextShimmer(
                              lineWidthPercent: .1,
                            ),
                            Gaps.hGap5,
                            const TextShimmer(
                              lineWidthPercent: .3,
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  Gaps.hGap16,
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 23,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const TextShimmer(
                              lineWidthPercent: .1,
                            ),
                            SizedBox(
                              width: 170,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: Dimens.dp6).r,
                                child: BaseShimmerWidget(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5.r),
                                    child: LinearProgressIndicator(
                                      value: 70,
                                      color: context.colors.primary,
                                      minHeight: 8, // Increase height for better visibility
                                      backgroundColor: context.colors.primary.withOpacity(.08),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const TextShimmer(
                              lineWidthPercent: .2,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 23,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const TextShimmer(
                              lineWidthPercent: .1,
                            ),
                            SizedBox(
                              width: 170,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: Dimens.dp6).r,
                                child: BaseShimmerWidget(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5.r),
                                    child: LinearProgressIndicator(
                                      value: 70,
                                      color: context.colors.primary,
                                      minHeight: 8, // Increase height for better visibility
                                      backgroundColor: context.colors.primary.withOpacity(.08),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const TextShimmer(
                              lineWidthPercent: .2,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 23,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const TextShimmer(
                              lineWidthPercent: .1,
                            ),
                            SizedBox(
                              width: 170,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: Dimens.dp6).r,
                                child: BaseShimmerWidget(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5.r),
                                    child: LinearProgressIndicator(
                                      value: 70,
                                      color: context.colors.primary,
                                      minHeight: 8, // Increase height for better visibility
                                      backgroundColor: context.colors.primary.withOpacity(.08),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const TextShimmer(
                              lineWidthPercent: .2,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 23,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const TextShimmer(
                              lineWidthPercent: .1,
                            ),
                            SizedBox(
                              width: 170,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: Dimens.dp6).r,
                                child: BaseShimmerWidget(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5.r),
                                    child: LinearProgressIndicator(
                                      value: 70,
                                      color: context.colors.primary,
                                      minHeight: 8, // Increase height for better visibility
                                      backgroundColor: context.colors.primary.withOpacity(.08),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const TextShimmer(
                              lineWidthPercent: .2,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 23,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const TextShimmer(
                              lineWidthPercent: .1,
                            ),
                            SizedBox(
                              width: 170,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: Dimens.dp6).r,
                                child: BaseShimmerWidget(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5.r),
                                    child: LinearProgressIndicator(
                                      value: 70,
                                      color: context.colors.primary,
                                      minHeight: 8, // Increase height for better visibility
                                      backgroundColor: context.colors.primary.withOpacity(.08),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const TextShimmer(
                              lineWidthPercent: .2,
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
