import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/places/domain/entities/get_cat_places_params.dart';
import 'package:flutter_tdd/features/places/domain/repository/places_repositories.dart';

class GetCatPlacesRequester extends Requester<List<PlaceModel>> {
  final GetCatPlacesParams params;

  GetCatPlacesRequester(this.params);

  @override
  Future<void> request({bool fromRemote = true}) async {
    var data = await getIt<PlacesRepository>().getCatPlaces(params);
    data.when(
      isSuccess: (data) {
        successState(data!);
      },
      isError: (error) {
        failedState(
          error,
          () {
            request(fromRemote: fromRemote);
          },
        );
      },
    );
  }
  void setLoadingState(){
    loadingState();
  }
}
