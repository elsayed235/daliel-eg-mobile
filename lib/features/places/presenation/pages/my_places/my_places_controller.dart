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
      await addToFavourites(data[index].isFav, placeId, context);
      myPlacesRequester.request();
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  Future<void> addToFavourites(
      bool isFav, int placeId, BuildContext context) async {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      var params = AddToFavParams(placeId: placeId);
      var data = await getIt<HomeRemoteDataSource>().favourite(params);
      data.when(
        isSuccess: (data) => AppSnackBar.showSimpleToast(
            msg: isFav
                ? Translate.of(context).itemDeletedFromFav
                : Translate.of(context).itemAddedToFav,
            type: ToastType.success),
        isError: (error) => AppSnackBar.showSimpleToast(
          msg: error.message,
        ),
      );
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  void confirmDeletePlace(BuildContext context, int id) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return ConfirmDialog(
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
