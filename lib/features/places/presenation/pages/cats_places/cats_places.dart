part of 'cats_places_imports.dart';

@RoutePage<bool>(name: 'CatsPlacesRoute')
class CatsPlaces extends StatefulWidget {
  final int id;
  final String name;
  final bool isSubscribed;

  const CatsPlaces({
    super.key,
    required this.id,
    required this.name,
    required this.isSubscribed,
  });

  @override
  State<CatsPlaces> createState() => _CatsPlacesState();
}

class _CatsPlacesState extends State<CatsPlaces> {
  late CatPLacesController controller;

  @override
  void initState() {
    controller = CatPLacesController(widget.id, widget.isSubscribed);
    super.initState();
  }

  @override
  void dispose() {
    controller.pagingController.dispose();
    super.dispose();
  }

  void _pop() => AutoRouter.of(context).maybePop(controller.isSubscribedObs.getValue());

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          tooltip: Translate.of(context).back,
          onPressed: _pop,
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
        onRefresh: () async => controller.pagingController.refresh(),
        child: PagedListView<int, PlaceModel>.separated(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          pagingController: controller.pagingController,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          builderDelegate: PagedChildBuilderDelegate<PlaceModel>(
            animateTransitions: true,
            noItemsFoundIndicatorBuilder: (context) => EmptyStateView(
              icon: Icons.storefront_outlined,
              title: Translate.of(context).noPlaces,
              message: Translate.of(context).follow_hint,
            ),
            firstPageErrorIndicatorBuilder: (context) => Padding(
              padding: const EdgeInsets.only(top: 24),
              child: SectionErrorView(onRetry: controller.pagingController.refresh),
            ),
            newPageErrorIndicatorBuilder: (context) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: SectionErrorView(onRetry: controller.pagingController.retryLastFailedRequest, height: 80),
            ),
            firstPageProgressIndicatorBuilder: (context) => Column(
              children: List.generate(
                3,
                (_) => const Padding(
                  padding: EdgeInsets.only(bottom: 14),
                  child: PlaceItemShimmer(allWidth: true),
                ),
              ),
            ),
            newPageProgressIndicatorBuilder: (context) => const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.6)),
              ),
            ),
            itemBuilder: (context, item, index) => PlaceItemWidget(
              // No refresh on return: it reset the list to page 1 and jumped
              // the user back to the top after every place visit.
              onRecallData: () {},
              isMyPlace: false,
              model: item,
            ),
          ),
        ),
      ),
    );
  }
}
