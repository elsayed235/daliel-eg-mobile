// ignore_for_file: invalid_use_of_protected_member

part of 'filter_imports.dart';

class FilterController {
  TextEditingController filter = TextEditingController();
  late FilterRequester filterRequester;
  final ObsValue<List<PlaceModel>> filteredPlacesObs = ObsValue.withInit([]);
  final debouncer = Debouncer(milliseconds: 500);

  FilterController() {
    filterRequester = FilterRequester(params: getParams());
  }

  void onFavourite(BuildContext context, int index) async {
    String lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    bool isAuth = context.read<DeviceCubit>().state.model.auth == true;
    final filterData = filterRequester.data ?? [];
    if (isAuth) {
      await addToFavourites(filterData[index].isFav, filterData[index].id!, lang, context);
      var value = filteredPlacesObs.getValue();
      value[index].isFav = !value[index].isFav;
      filterRequester.successState(filterData);
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  Future<void> addToFavourites(bool isFav, int placeId, String lang, BuildContext context) async {
    var params = AddToFavParams(placeId: placeId);
    var data = await getIt<HomeRemoteDataSource>().favourite(params);
    data.when(
      isSuccess: (data) => AppSnackBar.showSimpleToast(
          msg: isFav ? Translate.of(context).itemDeletedFromFav : Translate.of(context).itemAddedToFav,
          type: ToastType.success),
      isError: (error) => AppSnackBar.showSimpleToast(
        msg: error.message,
      ),
    );
  }

  Future<void> searchRequest(BuildContext context) async {
    if (filter.text != "") {
      filterRequester.request(params: getParams());
    } else {
      filterRequester.successState([]);
    }
  }

  SearchParams getParams() {
    return SearchParams(
      showLoader: false,
      search: filter.text,
    );
  }
}
