part of 'real_states_imports.dart';

class RealEStatesController {
  final ObsValue<int> observable = ObsValue.withInit(1);
  final ObsValue<bool> isFurnishedApartment = ObsValue.withInit(false);
  late GetRealStateRequester realEStatesRequester;

  RealEStatesController() {
    realEStatesRequester = GetRealStateRequester(
      getParams(),
    );
  }

  void onChangeTab(int index) {
    observable.setValue(index);
    observable.refresh();
    realEStatesRequester = GetRealStateRequester(getParams());
    realEStatesRequester.setLoadingState();
    realEStatesRequester.request();
  }

  Future<void> getIsFurnishedApartment(bool obsValue) async {
    isFurnishedApartment.setValue(!obsValue);
    isFurnishedApartment.refresh();
    realEStatesRequester = GetRealStateRequester(
      getParams(),
    );
    realEStatesRequester.setLoadingState();
    realEStatesRequester.request();
  }

  Future<void> getRentRealEState(bool canLoad) async {
    if (canLoad) realEStatesRequester.setLoadingState();
    realEStatesRequester.request();
  }

  Future<void> getOwnerRealEState(bool canLoad) async {
    if (canLoad) realEStatesRequester.setLoadingState();
    realEStatesRequester.request();
  }

  void confirmDeleteRealEState(
      String param, bool isOwner, BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return ConfirmDialog(
          danger: true,
          confirmText: Translate.of(context).areYouSure,
          onPressed: () => deleteRealEState(param, isOwner, context),
        );
      },
    );
  }

  Future<void> deleteRealEState(
      String param, bool isOwner, BuildContext context) async {
    var result = await getIt<RealStateRepository>().removeRealState(param);
    result.when(
      isSuccess: (data) async {
        if (isOwner) {
          await getOwnerRealEState(false);
        } else {
          await getRentRealEState(false);
        }
        AppSnackBar.showSimpleToast(
          msg: Translate.of(context).deletedSuccessfully,
          type: ToastType.success,
        );
        Navigator.of(context).pop();
      },
      isError: (error) {},
    );
  }

  Widget getRealStateTab() {
    if (observable.getValue() == 0) {
      return RentViewWidget(
        controller: this,
      );
    } else {
      return OwnerShipWidget(
        controller: this,
      );
    }
  }

  int getType() {
    if (observable.getValue() == 1) {
      return 0;
    } else {
      return 1;
    }
  }

  GetRealEStateParams getParams() {
    var params = GetRealEStateParams(
      type: getType(),
      isFurnishedApartment: isFurnishedApartment.getValue(),
    );
    print("params : ${params.toJson()}");
    return params;
  }
}
