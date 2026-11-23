part of 'main_screen_w_imports.dart';

class HotDealsSection extends StatelessWidget {
  final MainScreenController controller;
  final void Function() onSeaAllPressed;

  const HotDealsSection({super.key, required this.controller, required this.onSeaAllPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                Translate.of(context).hotDeals,
                style: AppTextStyle.s16_w700(
                  color: context.colors.black,
                ),
              ),
              InkWell(
                onTap: onSeaAllPressed,
                child: Row(
                  children: [
                    Text(
                      Translate.of(context).seeAll,
                      style: AppTextStyle.s13_w500(color: context.colors.primary),
                    ),
                    Gaps.hGap4,
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 15,
                      color: context.colors.primary,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        RequesterConsumer(
          requester: controller.offersRequester,
          successBuilder: (context, data, isLoading) {
            return SizedBox(
              height: 160,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  final fullWidth = MediaQuery.of(context).size.width;
                  if (index < 19) {
                    return SizedBox(
                      width: data.length == 1 ? fullWidth - 32 : fullWidth * 0.8,
                      child: OfferWidget(model: data[index]),
                    );
                  } else {
                    return const SizedBox(width: 0);
                  }
                },
                itemCount: data.length,
                separatorBuilder: (BuildContext context, int index) {
                  if (index < 19) {
                    return const SizedBox(width: 10);
                  } else {
                    return const SizedBox(
                      width: 0,
                    );
                  }
                },
              ),
            );
          },
          failureBuilder: (context, error, callback) => SizedBox(
            height: 160,
            child: Center(
                child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  Translate.of(context).error_general,
                  style: const AppTextStyle.s16_w400(color: Colors.red),
                ),
                const SizedBox(height: 10),
                InkWell(
                  onTap: () => callback.call(),
                  child: Text(
                    Translate.of(context).tryAgain,
                    style: AppTextStyle.s16_w800(color: context.colors.primary),
                  ),
                )
              ],
            )),
          ),
          loadingBuilder: (context) => SizedBox(
            height: 190.h,
            child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  return const OfferShimmer();
                }),
          ),
        ),
      ],
    );
  }
}
