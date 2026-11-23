// ignore_for_file: invalid_use_of_protected_member

part of 'all_cats_imports.dart';

class AllCatsController {
  final GetCatsRequester catsRequester = GetCatsRequester();

  /// Shows the categories passed from home immediately (no skeleton flash),
  /// then refreshes silently in the background.
  AllCatsController(List<CatModel> initial) {
    if (initial.isNotEmpty) {
      catsRequester.successState(initial);
      catsRequester.request();
    } else {
      getCats();
    }
  }

  Future<void> getCats({bool loading = true}) async {
    if (loading) catsRequester.setLoadingState();
    await catsRequester.request(fromRemote: false);
    await catsRequester.request();
  }

  void onTabOnCategory(int type, List<CatModel> data, BuildContext context, int index) async {
    final cat = data[index];
    if (type == 0) {
      AutoRouter.of(context).push(
        SubCatsRoute(id: cat.id, name: cat.name ?? "", isSubscribed: cat.isFollow ?? false),
      );
    } else if (type == 1) {
      AutoRouter.of(context).push(const RealStatesRoute());
    } else {
      AutoRouter.of(context).push(JobPageRoute(isUserJob: false));
    }
  }
}
