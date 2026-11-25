part of 'my_places_imports.dart';

class MyPlacesController {
  final GetMyPlacesRequester myPlacesRequester = GetMyPlacesRequester();
  final TextEditingController filter = TextEditingController();
  final debouncer = Debouncer(milliseconds: 500);
   ObsValue<List<PlaceModel>> myPlacesObs = ObsValue.withInit([]);


  MyPlacesController() {
    getMyPlaces();
  }

  void getMyPlaces() async {
    myPlacesRequester.setLoadingState();
    myPlacesRequester.request();
  }

  Future<void> onChangeFav(int placeId, BuildContext context) async {
    var data = myPlacesRequester.data;
    var index = data!.indexWhere((element) => element.id == placeId);
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      // Optimistic: flip the heart in place; no list reload / loader.
      final place = data[index];
      final was = place.isFav;
      place.isFav = !was;
      myPlacesRequester.successState(List.of(data));
      final ok = await addToFavourites(was, placeId, context);
      if (!ok) {
        place.isFav = was;
        final current = myPlacesRequester.data;
        if (current != null) myPlacesRequester.successState(List.of(current));
      }
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  /// Returns true when the server accepted the change.
  Future<bool> addToFavourites(bool isFav, int placeId, BuildContext context) async {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (!isAuth) {
      Utilities.showAuthDialog(context);
      return false;
    }
    var data = await getIt<HomeRemoteDataSource>().favourite(AddToFavParams(placeId: placeId));
    return data.when(
      isSuccess: (_) {
        AppSnackBar.showSimpleToast(
          msg: isFav ? Translate.of(context).itemDeletedFromFav : Translate.of(context).itemAddedToFav,
          type: ToastType.success,
        );
        return true;
      },
      isError: (error) {
        AppSnackBar.showSimpleToast(msg: error.message);
        return false;
      },
    );
  }

  void confirmDeletePlace(BuildContext context, int id) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return ConfirmDialog(
          danger: true,
          onPressed: () =>
              deletePlace(myPlacesRequester.data!.first.id!, context),
          confirmText: Translate.of(context).areYouSureDeletePlace,
        );
      },
    );
  }

  Future<void> deletePlace(int id, BuildContext context) async {
    var result = await getIt<PlacesDataSources>().deletePlace(id);
    result.when(
      isSuccess: (data) {
        getMyPlaces();
        AppSnackBar.showSimpleToast(
          msg: Translate.of(context).deletedSuccessfully,
          type: ToastType.success,
        );
        Navigator.of(context).pop();
      },
      isError: (error) {
        AppSnackBar.showSimpleToast(msg: error.message);
        Navigator.of(context).pop();
      },
    );
  }
}
