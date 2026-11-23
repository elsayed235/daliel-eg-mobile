import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/places/domain/entities/get_fav_places.dart';
import 'package:flutter_tdd/features/places/domain/repository/places_repositories.dart';

class GetFavPlacesRequester extends Requester<List<PlaceModel>> {
  late GetFavePlacesParams params ;

  GetFavPlacesRequester(this.params);
  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<PlacesRepository>().getFavouritePlaces(params);
    result.when(
      isSuccess: (data) {
        successState(data!);
      },
      isError: (error) {
        failedState(
          error,
          () => request(fromRemote: fromRemote),
        );
      },
    );
  }

  void setLoadingState() {
    loadingState();
  }
}
