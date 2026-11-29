part of 'place_details_imports.dart';

class PlaceDetailsController {
  /// obs
  final ObsValue<int> tabObs = ObsValue.withInit(0);

  /// The place's own listings, loaded lazily: most places have none, so the
  /// tab only appears once something comes back.
  GetPlaceProductsRequester? placeProductsRequester;

  void loadPlaceProducts(int placeId) {
    if (placeProductsRequester != null) return;
    placeProductsRequester = GetPlaceProductsRequester(placeId)..setLoadingState();
    placeProductsRequester!.request();
  }
  final ObsValue<int> rateObs = ObsValue.withInit(0);
  final ObsValue<int> rateValObs = ObsValue.withInit(0);
  final ObsValue<bool> favObs = ObsValue.withInit(false);
  final ObsValue<bool> appBarBgObs = ObsValue.withInit(false);
  final ObsValue<bool> loadingObs = ObsValue.withInit(false);

  /// controllers
  final TextEditingController commentController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final PagingController<int, PlaceModel> deliveryPagingController =
      PagingController(firstPageKey: 1);

  /// keys
  final GlobalKey<CustomButtonState> btnKey = GlobalKey();
  final GlobalKey<FormState> commentFormKey = GlobalKey();
  final GlobalKey<FormState> rateFormKey = GlobalKey();

  /// blocs
  final deliveryBloc = BaseBloc<List<PlaceModel>>([]);
  final imagesBloc = BaseBloc<List<ImgModel>>([]);
  final commentsBloc = BaseBloc<List<CommentModel>>([]);
  final offersBloc = BaseBloc<List<OfferModel>>([]);

  /// variables
  static const _deliveryPageSize = 10;
  late GetPlaceByIdRequester getPlacesByIdRequester;
  int rate = 0;
  int offersLoaded = 0;
  int imagesLoaded = 0;
  int commentsLoaded = 0;
  List<SocialMediaModel> socials(PlaceModel model, BuildContext context) => [
    SocialMediaModel(
      icon: Res.facebook,
      value: model.facebook,
      onTap: () => getIt<Utilities>().launchFacebook(model.facebook!, context),
    ),
    SocialMediaModel(
      icon: Res.instagram,
      value: model.instagram,
      onTap: () => getIt<Utilities>().launchInstagram(model.instagram ?? "", context),
    ),
    SocialMediaModel(
      icon: Res.snapChat,
      value: model.shapChat,
      onTap: () => getIt<Utilities>().launchSnapchat(model.shapChat ?? "", context),
    ),
    SocialMediaModel(
      icon: Res.youtube,
      value: model.youtupe,
      onTap: () => getIt<Utilities>().launchYouTube(model.youtupe ?? "", context),
    ),
    SocialMediaModel(
      icon: Res.whatsapp,
      value: model.whatsUp,
      onTap: () => getIt<Utilities>().launchWhatsApp(
        phone: model.whatsUp ?? "",
      ),
    ),
    SocialMediaModel(
      icon: Res.twitter,
      value: model.twitter,
      onTap: () => getIt<Utilities>().launchTwitter(model.twitter ?? "", context),
    ),
  ];

  PlaceDetailsController(int id) {
    getPlacesByIdRequester = GetPlaceByIdRequester(GetPlaceByIdParams(id: id));
    _onInit(id);
    scrollOffsetListener();
  }

  /// methods
  Future<void> getImages(int placeId) async {
    var result = await getIt<PlacesRepository>().getImages(placeId);
    result.when(
      isSuccess: (data) {
        imagesBloc.successState(data);
      },
      isError: (error) {},
    );
  }

  Future<void> getOffers(int placeId) async {
    if (offersLoaded == 0) offersBloc.loadingState();
    var result = await getIt<PlacesRepository>().getOffers(placeId);
    result.when(
      isSuccess: (data) {
        // Was `data! + data`, which showed every offer twice.
        offersBloc.successState(data ?? []);
        offersLoaded++;
      },
      isError: (error) {},
    );
  }

  void _onInit(int id) async {
    await getPlaceById(id);
    increaseViews(id);
    getImages(id);
    getListComment(id);
    getOffers(id);
    loadPlaceProducts(id);
    final place = getPlacesByIdRequester.data;
    if (place != null) syncModelToObservables(place);
  }

  void syncModelToObservables(PlaceModel model) {
    rateValObs.setValue(model.rate ?? 0);
    rateValObs.refresh();
    favObs.setValue(model.isFav);
    favObs.refresh();
  }

  Future<void> fetchDeliveryPage({required int catId, required int pageKey}) async {
    try {
      final newItems = await getCatPlaces(currentPage: pageKey, id: catId, true);
      final isLastPage = newItems.data!.length < _deliveryPageSize;
      if (isLastPage) {
        deliveryPagingController.appendLastPage(newItems.data!.reversed.toList());
      } else {
        final nextPageKey = pageKey + 1;
        deliveryPagingController.appendPage(newItems.data!.reversed.toList(), nextPageKey);
      }
    } catch (error) {
      deliveryPagingController.error = error;
    }
  }

  Future<void> increaseViews(int placeId) async {
    await getIt<PlacesDataSources>().increaseView(placeId);
  }

  Future<void> deletePlace(int id, BuildContext context) async {
    var result = await getIt<PlacesDataSources>().deletePlace(id);
    result.when(
      isSuccess: (data) {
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

  Future<MyResult<List<PlaceModel>>> getCatPlaces(bool fromRemote,
      {required int id, required int currentPage}) async {
    var params = _catPlacesParams(id, currentPage);
    return await getIt<PlacesRepository>().getCatPlaces(
      params,
    );
  }

  void confirmDeletePlace(BuildContext context, int id) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return ConfirmDialog(
          danger: true,
          onPressed: () => deletePlace(id, context),
          confirmText: Translate.of(context).areYouSureDeletePlace,
        );
      },
    );
  }

  Future<void> getPlaceById(int placeId) async {
    await getPlacesByIdRequester.request();
    rateValObs.setValue(getPlacesByIdRequester.data?.rate ?? 0);
    rateValObs.refresh();
  }

  Future<void> onChangeFav(int placeId, BuildContext context, bool isFav) async {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      var value = favObs.getValue();
      await addToFavourites(placeId, context, isFav);
      favObs.setValue(!value);
      favObs.refresh();
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  Future<void> getListComment(int placeI) async {
    if (commentsLoaded == 0) commentsBloc.loadingState();
    var result = await getIt<PlacesRepository>().getListComments(ListCommentsParams(
      placeId: placeI,
    ));
    result.when(
        isSuccess: (data) {
          commentsBloc.successState(data);
          commentsLoaded++;
        },
        isError: (error) {});
  }

  Future<void> addToFavourites(int placeId, BuildContext context, bool isFav) async {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      var params = AddToFavParams(placeId: placeId);
      // Optimistic: flip the heart now (no loader), put it back if the call fails.
      void setFav(bool value) {
        final model = getPlacesByIdRequester.data;
        if (model == null) return;
        model.isFav = value;
        getPlacesByIdRequester.setSuccessState(model);
      }

      setFav(!isFav);
      var data = await getIt<HomeRemoteDataSource>().favourite(params);
      data.when(
        // No message on success: the heart itself is the feedback.
        isSuccess: (_) {},
        isError: (error) {
          setFav(isFav);
          AppSnackBar.showSimpleToast(msg: error.message);
        },
      );
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  Future<void> getImagesByPlaceId(int placeId) async {
    var result = await getIt<PlacesRepository>().getImages(placeId);
    result.when(
      isSuccess: (data) {},
      isError: (error) {},
    );
  }

  Future<void> addComment(int placeId, BuildContext context) async {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      var params = _addCommentParams(placeId);
      // if (commentFormKey.currentState!.validate()) {
        loadingObs.setValue(true);
        var result = await getIt<PlacesRepository>().addComment(params);
        result.when(
          isSuccess: (data) {
            if (data != null) {
              getListComment(placeId);
              AppSnackBar.showSimpleToast(
                  msg: Translate.of(context).commentAdded, type: ToastType.success);
              commentController.text = "";
              loadingObs.setValue(false);
              Navigator.pop(context);
            }
          },
          isError: (error) {
            loadingObs.setValue(false);
            AppSnackBar.showSimpleToast(msg: error.message);
            Navigator.pop(context);
          },
        );
      // }
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  Future<void> addRate(int placeId, BuildContext context, bool isRate) async {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      // if (isRate) {
      //   AppSnackBar.showSimpleToast(msg: Translate.of(context).ratePreviously);
      //   Navigator.pop(context);
      //   return;
      // } else {
      // Validate before calling the API (a 0-star rate used to be sent and
      // then silently ignored, leaving the loader spinning).
      if (rateObs.getValue() == 0) {
        AppSnackBar.showSimpleToast(msg: Translate.of(context).rate);
        return;
      }
      var params = _addRateParams(placeId);
      loadingObs.setValue(true);
      var result = await getIt<PlacesRepository>().addRate(params);
      if (!context.mounted) return;
      {
        result.when(
          isSuccess: (data) async {
            if (commentController.text.isNotEmpty) {
              addComment(placeId, context);
            } else {
              AppSnackBar.showSimpleToast(
                  msg: Translate.of(context).rateAdded, type: ToastType.success);
              getPlaceById(placeId);
              loadingObs.setValue(false);
              Navigator.pop(context);
            }
          },
          isError: (error) {
            loadingObs.setValue(false);
            AppSnackBar.showSimpleToast(msg: error.message);
            Navigator.pop(context);
          },
        );
      }
      // }
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  void scrollOffsetListener() {
    scrollController.addListener(() {
      final updateValue = scrollController.position.pixels > 220;
      // Only notify on change (it used to emit on every scroll frame).
      if (updateValue != appBarBgObs.getValue()) appBarBgObs.setValue(updateValue);
    });
  }

  /// sheets & dialogs
  void showRateCommentDialog(BuildContext context) {
    bool isAuth = context.read<DeviceCubit>().state.model.auth;
    if (isAuth) {
      showModalBottomSheet(
        context: context,
        builder: (context) => RateDialog(
          isRate: getPlacesByIdRequester.data!.isRate ?? false,
          rate: getPlacesByIdRequester.data!.rate?.toDouble(),
          placeId: getPlacesByIdRequester.data!.id!,
          controller: this,
        ),
      );
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  void showDeliverySheet(BuildContext context) {
    AppBottomSheets.showScrollableBody(
      context: context,
      builder: (context) {
        return DeliverySheet(controller: this);
      },
    );
  }

  // void showCommentDialog(BuildContext context, int placeId) {
  //   final auth = context.read<DeviceCubit>().state.model.auth;
  //   if (!auth) {
  //     Utilities.showAuthDialog(context);
  //     return;
  //   }
  //   showDialog(
  //     context: context,
  //     builder: (context) => CommentDialog(placeId: placeId, controller: this),
  //   );
  // }

  /// params
  CommentParams _addCommentParams(int placeId) {
    return CommentParams(
      comment: commentController.text,
      lang: getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode,
      placeId: placeId,
    );
  }

  AddRateParams _addRateParams(int placeId) {
    return AddRateParams(
      lang: getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode,
      placeId: placeId,
      rate: rateObs.getValue(),
    );
  }

  GetCatPlacesParams _catPlacesParams(int id, int page) {
    return GetCatPlacesParams(subCatId: id, currentPage: page);
  }
}
