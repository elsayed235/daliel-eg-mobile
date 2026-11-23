part of 'subscriptions_widgets_imports.dart';

class SubscriptionItemShimmer extends StatelessWidget {
  const SubscriptionItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.6 ,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              BaseShimmerWidget(
                child:  Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: context.colors.greyWhite.withOpacity(0.3)),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(2, 2),
                        color: context.colors.slightDeepGray.withOpacity(0.1),
                        blurRadius: 1,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const TextShimmer(lineWidthPercent: 0.2),
                          Icon(
                            Icons.access_time,
                            color: Colors.grey.withOpacity(0.7),
                            size: 20,
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 10
                      ),
                      const TextShimmer(lineWidthPercent: 0.5),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
