// ignore_for_file: invalid_use_of_protected_member

part of 'cats_places_imports.dart';

class CatPLacesController {
  final ObsValue<bool> isSubscribedObs = ObsValue.withInit(false);
  final ObsValue<List<PlaceModel>> placesObs = ObsValue.withInit([]);
  final PagingController<int, PlaceModel> pagingController = PagingController(firstPageKey: 1);
  static const _pageSize = 10;
  final ObsValue<bool> isRefreshingObs = ObsValue.withInit(false);
  final loadTimesObs = ObsValue<int>.withInit(0);

  CatPLacesController(int id, bool isSubscribed) {
    isSubscribedObs.setValue(isSubscribed);
    pagingController.addPageRequestListener((pageKey) async{
      fetchPage(
        catId: id,
        pageKey: pageKey,
      );
    });
  }

  Future<void> fetchPage({required int catId, required int pageKey}) async {
    try {
      final newItems = await getCatPlaces(currentPage: pageKey, id: catId, true);
      loadTimesObs.setValue(loadTimesObs.getValue() + 1);
      final items = newItems.data;
      if (items == null) {
        // Error result: surface it to the list (retry UI) instead of
        // crashing on `data!`.
        pagingController.error = newItems;
        return;
      }
      final isLastPage = items.length < _pageSize;
      if (isLastPage) {
        pagingController.appendLastPage(items.reversed.toList());
      } else {
        pagingController.appendPage(items.reversed.toList(), pageKey + 1);
      }
    } catch (error) {
      // Was `rethrow`: the paging controller never learned about the failure
      // and the loader spun forever.
      pagingController.error = error;
    }
  }

  Future<MyResult<List<PlaceModel>>> getCatPlaces(bool fromRemote, {required int id, required int currentPage}) async {
    var params = _catPlacesParams(id, currentPage);
    return await getIt<PlacesRepository>().getCatPlaces(
      params,
    );
  }

  Future<void> onSubscribe(int subCatId, BuildContext context, bool isSubscribed) async {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      var params = SetSubscribeCategoryParams(subCatId: subCatId);
      if (isSubscribed) {
        unsubscribe(params, context);
      } else {
        subscribe(params, context);
      }
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  void subscribe(SetSubscribeCategoryParams params, BuildContext context) async {
    var result = await getIt<PlacesRepository>().setSubscribeCategory(params);
    result.when(
      isSuccess: (data) {
        AppSnackBar.showSimpleToast(type: ToastType.success, msg: Translate.of(context).subscribeDone);
        isSubscribedObs.setValue(true);
        isSubscribedObs.refresh();
      },
      isError: (error) {
        return;
      },
    );
  }

  void unsubscribe(SetSubscribeCategoryParams params, BuildContext context) async {
    var result = await getIt<PlacesRepository>().setUnSubscribeCategory(params);
    result.when(
      isSuccess: (data) {
        AppSnackBar.showSimpleToast(
          type: ToastType.success,
          msg: Translate.of(context).unsubscribeDone,
        );
        isSubscribedObs.setValue(false);
        isSubscribedObs.refresh();
      },
      isError: (error) {
        return;
      },
    );
  }

  Future<void> onChangeFav(bool isFav, int placeId, BuildContext context) async {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      await addToFavourites(isFav, placeId, context);
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  Future<void> addToFavourites(bool isFav, int placeId, BuildContext context) async {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      var params = AddToFavParams(placeId: placeId);
      var data = await getIt<HomeRemoteDataSource>().favourite(params);
      data.when(
        isSuccess: (data) {
          AppSnackBar.showSimpleToast(
            msg: isFav ? Translate.of(context).itemDeletedFromFav : Translate.of(context).itemAddedToFav,
            type: ToastType.success,
          );
          pagingController.refresh();
          isRefreshingObs.setValue(true);
          isRefreshingObs.refresh();
        },
        isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
      );
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  GetCatPlacesParams _catPlacesParams(int id, int page) {
    return GetCatPlacesParams(subCatId: id, currentPage: page);
  }
}
