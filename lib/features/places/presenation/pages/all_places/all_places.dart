part of 'all_places_imports.dart';

@RoutePage(name: 'AllPlacesRoute')
class AllPLaces extends StatefulWidget {
  final PlacesViewTypes type;

  const AllPLaces({super.key, required this.type});

  @override
  State<AllPLaces> createState() => _AllPLacesState();
}

class _AllPLacesState extends State<AllPLaces> {
  late AllPlacesController controller;

  @override
  void initState() {
    controller = AllPlacesController(widget.type);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: false,
          leading: IconButton(
            tooltip: Translate.of(context).back,
            onPressed: () => AutoRouter.of(context).maybePop(true),
            icon: const AppIcon(AppIcons.back),
          ),
          title: Text(Translate.of(context).all_places),
        ),
        body: RefreshIndicator(
          color: context.colors.primary,
          onRefresh: () async => controller.pagingController.refresh(),
          child: PagedListView<int, PlaceModel>(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          pagingController: controller.pagingController,
          builderDelegate: PagedChildBuilderDelegate<PlaceModel>(
            itemBuilder: (context, item, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: PlaceItemWidget(
                  // No refresh on return (it reset the list and jumped to top).
                  onRecallData: () {},
                  isMyPlace: false,
                  model: item,
                ),
              );
            },
            noItemsFoundIndicatorBuilder: (context) =>
                EmptyStateView(icon: AppIcons.store, title: Translate.of(context).noPlaces),
            firstPageErrorIndicatorBuilder: (context) =>
                EmptyStateView.error(onRetry: controller.pagingController.refresh),
            firstPageProgressIndicatorBuilder: (context) {
              return ObsValueConsumer<bool>(
                observable: controller.isRefreshingObs,
                builder: (context, value) => Visibility(
                  visible: value == false,
                  replacement: Center(
                    child: CircularProgressIndicator(
                      color: context.colors.primary,
                    ),
                  ),
                  child: const AllPlacesLoadingView(),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
