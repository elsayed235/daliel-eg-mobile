part of 'sub_cats_imports.dart';

class SubCatsController {
  late GetSubCatsRequester subCatsRequester;

  final ObsValue<bool> isSubscribedObs = ObsValue.withInit(false);
  final GetAdsRequester adsRequester = GetAdsRequester();

  SubCatsController(int id, bool isSubscribed) {
    subCatsRequester = GetSubCatsRequester(params: SubCatsParams(id: '$id'));
    getAds();
    getSubCats();
    isSubscribedObs.setValue(isSubscribed);
    isSubscribedObs.refresh();
  }
  Future<void> getAds ()async{
    adsRequester.setLoadingState();
    adsRequester.request();
    adsRequester.request(fromRemote: true);
  }
  void onTabOnCategory(
      int type, List<CatModel> data, BuildContext context, int index) async {
    if (type == 0) {
      bool? result = await AutoRouter.of(context).push(
        CatsPlacesRoute(
          id: data[index].id,
          name: data[index].name ?? "",
          isSubscribed: data[index].isFollow!,
        ),
      ) as bool?;
      if (result != null) {
        getSubCats();
      }
    } else if (type == 1) {
      AutoRouter.of(context).push(const RealStatesRoute());
    } else {
      AutoRouter.of(context).push(JobPageRoute(isUserJob: false));
    }
  }

  Future<void> onSubscribe(
      int catId, BuildContext context, bool isSubscribed) async {
    var params = SetSubscribeCategoryParams(catId: catId);
    if (isSubscribed) {
      unsubscribe(params, context);
    } else {
      subscribe(params, context);
    }
    getSubCats();
  }

  void subscribe(
      SetSubscribeCategoryParams params, BuildContext context) async {
    var result = await getIt<PlacesRepository>().setSubscribeCategory(params);
    result.when(
      isSuccess: (data) {
        AppSnackBar.showSimpleToast(
          type: ToastType.success,
          msg: Translate.of(context).itemAdded,
        );
        isSubscribedObs.setValue(true);
        isSubscribedObs.refresh();
      },
      isError: (error) {
        return;
      },
    );
  }

  void unsubscribe(
      SetSubscribeCategoryParams params, BuildContext context) async {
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

  void getSubCats() {
    subCatsRequester.setLoadingState();
    subCatsRequester.request(fromRemote: true);
    subCatsRequester.request();
  }
}
