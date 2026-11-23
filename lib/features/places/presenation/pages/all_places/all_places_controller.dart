part of 'all_places_imports.dart';

class AllPlacesController {
  final PagingController<int, PlaceModel> pagingController =
      PagingController(firstPageKey: 1);
  static const _pageSize = 10;
  final ObsValue<bool> isRefreshingObs = ObsValue.withInit(false);

  AllPlacesController(PlacesViewTypes type) {
    pagingController.addPageRequestListener((pageKey) {
      fetchPage(pageKey, type);
    });
  }

  Future<void> fetchPage(int pageKey, PlacesViewTypes type) async {
    try {
      final newItems = await getRequest(type, pageKey);
      final isLastPage = newItems.data!.length < _pageSize;
      if (isLastPage) {
        pagingController.appendLastPage(newItems.data!.reversed.toList());
      } else {
        final nextPageKey = pageKey + newItems.data!.length;
        pagingController.appendPage(newItems.data!.reversed.toList(), nextPageKey);
      }
    } catch (error) {
      pagingController.error = error;
    }
  }

  Future<MyResult<List<PlaceModel>>> getRequest(PlacesViewTypes type,int pageNumber) async {
    switch (type) {
      case PlacesViewTypes.special:
        return getIt<HomeRepository>().getSpecialPlaces(
          GetSpecialPlacesParams(refresh: true, pageKey: pageNumber),
        );
      case PlacesViewTypes.nearby:
        return getIt<HomeRepository>().getNearbyPlaces(
          GetNearByPlacesParams(refresh: true, pageNumber: pageNumber),
        );
      case PlacesViewTypes.latest:
        return getIt<HomeRepository>().getLatestPlaces(
          GetLatestPlacesParams(refresh: true, pageKey: pageNumber),
        );
    }
  }
}
