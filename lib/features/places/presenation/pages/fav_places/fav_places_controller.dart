// ignore_for_file: invalid_use_of_protected_member

part of 'fav_profile_imports.dart';

class FavouritePLacesController {
  // Created once. It used to be re-created on every refresh while the screen
  // stayed subscribed to the first instance, so refreshes never showed up.
  final GetFavPlacesRequester getFavPlacesRequester = GetFavPlacesRequester(GetFavePlacesParams());

  FavouritePLacesController() {
    getFavPlacesRequester.setLoadingState();
    getFavPlacesRequester.request();
  }

  Future<void> getFavouritePlaces() => getFavPlacesRequester.request();

  /// Removes the place from the list immediately; restores it if the API
  /// call fails (it was removed even on failure before).
  Future<void> removeFavourite(PlaceModel place, BuildContext context) async {
    final list = getFavPlacesRequester.data;
    if (list == null || place.id == null) return;
    final index = list.indexWhere((e) => e.id == place.id);
    if (index < 0) return;
    HapticFeedback.lightImpact();
    final updated = List.of(list)..removeAt(index);
    getFavPlacesRequester.successState(updated);

    final result = await getIt<HomeRemoteDataSource>().favourite(AddToFavParams(placeId: place.id!));
    result.when(
      isSuccess: (_) => AppSnackBar.showSimpleToast(msg: Translate.s.itemDeletedFromFav, type: ToastType.success),
      isError: (error) {
        AppSnackBar.showSimpleToast(msg: error.message);
        final current = List.of(getFavPlacesRequester.data ?? const <PlaceModel>[]);
        current.insert(index.clamp(0, current.length), place);
        getFavPlacesRequester.successState(current);
      },
    );
  }
}
