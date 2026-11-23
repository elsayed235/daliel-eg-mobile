part of 'all_cats_imports.dart';
class AllCatsController {
  final GetCatsRequester catsRequester = GetCatsRequester();

  AllCatsController() {
    getCats();
  }

  Future<void> getCats({bool loading = true}) async {
    catsRequester.setLoadingState();
    await catsRequester.request(fromRemote: false);
    await catsRequester.request();
  }
  void onTabOnCategory(
      int type, List<CatModel> data, BuildContext context, int index) async {
    if (type == 0) {
      AutoRouter.of(context).push(
        SubCatsRoute(
          id: data[index].id,
          name: data[index].name ?? "",
          isSubscribed: data[index].isFollow!,
        ),
      );
    } else if (type == 1) {
      AutoRouter.of(context).push(const RealStatesRoute());
    } else {
      AutoRouter.of(context).push(JobPageRoute(isUserJob: false));
    }
  }


}