import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/places/data/data_sources/places_data_sources.dart';

class GetMyPlacesRequester extends Requester<List<PlaceModel>> {
  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt.get<PlacesDataSources>().getMyPlaces(fromRemote);
    result.when(
      isSuccess: (data) {
        successState(data!);
      },
      isError: (error) {
        failedState(error, () {
          request(fromRemote: fromRemote);
        });
      },
    );
  }

  void setLoadingState() {
    loadingState();
  }
}
