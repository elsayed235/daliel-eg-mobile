part of 'sub_cats_imports.dart';

@RoutePage<bool>(name: 'SubCatsRoute')
class SubCats extends StatefulWidget {
  final int id;
  final String name;
  final bool isSubscribed;

  const SubCats({super.key, required this.id, required this.name, required this.isSubscribed});

  @override
  State<SubCats> createState() => _SubCatsState();
}

class _SubCatsState extends State<SubCats> {
  late SubCatsController controller;

  static const _grid = SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 4,
    mainAxisExtent: 108,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  );

  @override
  void initState() {
    controller = SubCatsController(widget.id, widget.isSubscribed);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bannerW = MediaQuery.sizeOf(context).width - 32;
    final bannerH = bannerW / 2.3;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          tooltip: Translate.of(context).back,
          onPressed: () => AutoRouter.of(context).maybePop(true),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(widget.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          ObsValueConsumer<bool>(
            observable: controller.isSubscribedObs,
            builder: (context, isSubscribed) => FollowButton(
              following: isSubscribed,
              onTap: () => controller.onSubscribe(widget.id, context, isSubscribed),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: RefreshIndicator(
        color: colors.primary,
        onRefresh: () => controller.getSubCats(loading: false),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // Sponsored banner for this category (collapses when none/failed).
            SliverToBoxAdapter(
              child: RequesterConsumer<List<AdModel>>(
                requester: controller.adsRequester,
                successBuilder: (context, data, isLoading) {
                  if (data.isEmpty) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: SizedBox(
                      height: bannerH,
                      child: Swiper(
                        itemCount: data.length,
                        autoplay: data.length > 1,
                        autoplayDelay: 4500,
                        loop: data.length > 1,
                        itemBuilder: (context, index) {
                          final ad = data[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Material(
                              color: colors.shimmerBase,
                              borderRadius: BorderRadius.circular(18),
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () {
                                  if ((ad.url ?? '').isNotEmpty) {
                                    Utilities.lunchUrl(ad.url!);
                                  } else if (ad.place?.id != null) {
                                    AutoRouter.of(context).push(PlaceDetailsRoute(id: ad.place!.id!, isMyPlace: false));
                                  } else if ((ad.img ?? '').isNotEmpty) {
                                    AutoRouter.of(context).push(ImageZoomRoute(images: [ad.img!], position: 0));
                                  }
                                },
                                child: CachedImage(
                                  zoomImage: false,
                                  haveRadius: false,
                                  fit: BoxFit.cover,
                                  width: bannerW,
                                  height: bannerH,
                                  url: ad.img ?? '',
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
                failureBuilder: (context, error, callback) => const SizedBox.shrink(),
                loadingBuilder: (context) => Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: BaseShimmerWidget(child: SkeletonBox(width: bannerW, height: bannerH, radius: 18)),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 8),
                child: Text(
                  Translate.of(context).sub_categories,
                  style: AppTextStyle.s18_w700(color: colors.ink),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: RequesterConsumer<List<CatModel>>(
                requester: controller.subCatsRequester,
                failureBuilder: (context, error, callback) => SectionErrorView(onRetry: callback),
                successBuilder: (context, data, isLoading) {
                  if (data.isEmpty) {
                    return EmptyStateView(icon: Icons.category_outlined, title: Translate.of(context).no_data);
                  }
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 32),
                    gridDelegate: _grid,
                    itemCount: data.length,
                    itemBuilder: (context, index) => CatItemWidget(
                      cat: data[index],
                      onTap: () => controller.onTabOnCategory(0, data, context, index),
                    ),
                  );
                },
                // Same grid as the loaded state so nothing jumps (was 4 → 3 cols).
                loadingBuilder: (BuildContext context) => GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 32),
                  gridDelegate: _grid,
                  itemCount: 12,
                  itemBuilder: (_, __) => const BaseShimmerWidget(
                    child: Column(
                      children: [
                        SizedBox(height: 4),
                        SkeletonBox(width: 64, height: 64, radius: 18),
                        SizedBox(height: 8),
                        SkeletonBox(width: 52, height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
