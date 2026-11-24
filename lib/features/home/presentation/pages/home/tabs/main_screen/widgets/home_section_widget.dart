part of 'main_screen_w_imports.dart';

/// Horizontal carousel of places (featured / top / latest).
class HomeSectionWidget extends StatelessWidget {
  final PlacesViewTypes type;
  final MainScreenController controller;
  final bool? haveSeeAll;

  const HomeSectionWidget({super.key, required this.type, required this.controller, this.haveSeeAll});

  static const double _imageHeight = 128;

  /// Fixed list height = card height (+ room for the card shadow), so the
  /// skeleton and the real cards occupy exactly the same space.
  /// Card content (~224) + 16 bottom for the shadow. Cards are top-aligned
  /// and hug their content, so a taller list never leaves empty card space.
  static const double _listHeight = 238;

  double _cardWidth(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width * 0.64;
    return w > 300 ? 300 : w;
  }

  SectionHeader _header(BuildContext context) => SectionHeader(
        title: controller.getPlacesTitle(type, context),
        onSeeAll: haveSeeAll == false ? null : () => AutoRouter.of(context).push(AllPlacesRoute(type: type)),
      );

  @override
  Widget build(BuildContext context) {
    final lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    final requester = controller.getPlacesRequester(type);
    final cardWidth = _cardWidth(context);

    return RequesterConsumer<List<PlaceModel>>(
      requester: requester,
      successBuilder: (context, data, isLoading) {
        if (data.isEmpty) return const SizedBox.shrink();
        final list = data.take(10).toList();
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(context),
            SizedBox(
              height: _listHeight,
              child: ListView.separated(
                itemCount: list.length,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                scrollDirection: Axis.horizontal,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: cardWidth,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: PlaceItemWidget(
                      key: ValueKey(list[index].id),
                      imageHeight: _imageHeight,
                      onTap: () => controller.onFavourite(context, requester, index, lang),
                      onRecallData: () => controller.refreshPlaces(),
                      model: list[index],
                      isMyPlace: false,
                    ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
      loadingBuilder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(context),
          SizedBox(
            height: _listHeight,
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, __) => SizedBox(
                width: cardWidth,
                child: const PlaceItemShimmer(allWidth: true, imageHeight: _imageHeight),
              ),
            ),
          ),
        ],
      ),
      failureBuilder: (context, error, callback) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(context),
          SectionErrorView(onRetry: callback, height: 96),
        ],
      ),
    );
  }
}
