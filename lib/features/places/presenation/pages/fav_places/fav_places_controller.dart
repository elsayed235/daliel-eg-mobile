part of 'fav_profile_imports.dart';

class FavouritePLacesController {
  late GetFavPlacesRequester getFavPlacesRequester;

  FavouritePLacesController() {
    getFavouritePlaces();
  }

  Future<void> addToFavourites(bool isFav, int placeId, BuildContext context) async {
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
        isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
      );
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  Future<void> onChangeFav(int placeId, BuildContext context) async {
    var data = getFavPlacesRequester.data;
    var index = data!.indexWhere((element) => element.id == placeId);

    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      await addToFavourites(data[index].isFav, placeId, context);
      getFavPlacesRequester.request();
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  Future<void> getFavouritePlaces() async {
    GetFavePlacesParams params = GetFavePlacesParams();
    getFavPlacesRequester = GetFavPlacesRequester(params);
    getFavPlacesRequester.setLoadingState();
    await getFavPlacesRequester.request();
  }
}
