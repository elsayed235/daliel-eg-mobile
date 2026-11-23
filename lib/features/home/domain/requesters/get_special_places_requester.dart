import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_special_places_params.dart';
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart';

class GetSpecialPlacesRequester extends Requester<List<PlaceModel>> {
  @override
  Future<void> request({bool fromRemote = true}) async{
    var result = await getIt<HomeRepository>().getSpecialPlaces(GetSpecialPlacesParams(refresh: fromRemote));
    result.when(
      isSuccess: (data) {
        successState(data??[]);
      },
      isError: (error) {
        failedState(error, () {
          request(fromRemote:fromRemote);
        });
      }
    );
  }
  void setLoadingState () {
    loadingState();
  }
}