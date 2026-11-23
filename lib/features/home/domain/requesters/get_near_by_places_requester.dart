import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_near_by_places_params.dart';
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart';

class GetNearByPlacesRequester extends Requester<List<PlaceModel>> {
  List<PlaceModel> fetchedData = [];
  @override
  Future<MyResult<List<PlaceModel>>> request({bool fromRemote = true}) async{
    var result = await getIt<HomeRepository>().getNearbyPlaces(GetNearByPlacesParams(refresh: fromRemote , pageNumber: 1));
    result.when(
        isSuccess: (data) {
          successState(data??[]);
          fetchedData = data!;
        },
        isError: (error) {
          failedState(error, () {
            request(fromRemote:fromRemote);
          });
        }
    );
    return result ;
  }
  void setLoadingState () {
    loadingState();
  }

}