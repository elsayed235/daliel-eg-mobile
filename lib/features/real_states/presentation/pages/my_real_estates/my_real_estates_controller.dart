part of 'my_real_estates_imports.dart';
class MyRealEstateController {
  late GetMyRealStateRequester myRealStateRequester ;
  MyRealEstateController(){
    myRealStateRequester = GetMyRealStateRequester(getParams());
    getMyRealEstate();
  }

  Future<void> getMyRealEstate()async{
    myRealStateRequester.setLoadingState();
    myRealStateRequester.request();
  }

  GetRealEStateParams getParams() {
    var params = GetRealEStateParams();
    print("params : ${params.toJson()}");
    return params;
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
        myRealStateRequester.request();
        // if (isOwner) {
        //   await getOwnerRealEState(false);
        // } else {
        //   await getRentRealEState(false);
        // }
        AppSnackBar.showSimpleToast(
          msg: Translate.of(context).deletedSuccessfully,
          type: ToastType.success,
        );
        Navigator.of(context).pop();
      },
      isError: (error) {},
    );
  }


}