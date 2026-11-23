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
    return RefreshIndicator(
      onRefresh: () async => controller.pagingController.refresh(),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: InkWell(
            onTap: () => AutoRouter.of(context).maybePop(true),
            child: Icon(
              Icons.arrow_back,
              size: 22,
              color: context.colors.primary,
            ),
          ),
          backgroundColor: Colors.transparent,
          title: Text(
            Translate.of(context).all_places,
            style: const AppTextStyle.s14_w500(color: Colors.black),
          ),
        ),
        body: PagedListView<int, PlaceModel>(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          pagingController: controller.pagingController,
          builderDelegate: PagedChildBuilderDelegate<PlaceModel>(
            itemBuilder: (context, item, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: PlaceItemWidget(
                  onRecallData: () {
                    controller.isRefreshingObs.setValue(true);
                    controller.pagingController.refresh();
                  },
                  cardMargin: const EdgeInsets.only(bottom: 10),
                  isMyPlace: false,
                  model: item,
                ),
              );
            },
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
