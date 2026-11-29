part of 'main_screen_w_imports.dart';

/// Offers = the urgency / marketing hook. Hidden entirely when there are no
/// offers instead of showing an empty titled block.
class HotDealsSection extends StatelessWidget {
  final MainScreenController controller;
  final void Function() onSeaAllPressed;

  const HotDealsSection({super.key, required this.controller, required this.onSeaAllPressed});

  static const double _height = 168;

  @override
  Widget build(BuildContext context) {
    SectionHeader header({int count = 0}) => SectionHeader(
          title: Translate.of(context).hotDeals,
          leading: AppIcon(AppIcons.fire, color: context.colors.primary, size: 22),
          // Same rule as the place rows: no "see all" for a short list.
          onSeeAll: count > HomeSectionWidget.seeAllThreshold ? onSeaAllPressed : null,
        );

    return RequesterConsumer<List<OfferModel>>(
      requester: controller.offersRequester,
      successBuilder: (context, data, isLoading) {
        if (data.isEmpty) return const SizedBox.shrink();
        final width = MediaQuery.sizeOf(context).width;
        final items = data.take(10).toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            header(count: data.length),
            SizedBox(
              height: _height,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) => SizedBox(
                  width: items.length == 1 ? width - 32 : width * 0.8,
                  child: OfferWidget(model: items[index]),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        );
      },
      failureBuilder: (context, error, callback) => const SizedBox.shrink(),
      loadingBuilder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          header(),
          SizedBox(
            height: _height,
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: 2,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) => OfferShimmer(width: MediaQuery.sizeOf(context).width * 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
