import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/places/domain/entities/get_place_by_id.dart';
import 'package:flutter_tdd/features/places/domain/repository/places_repositories.dart';

class GetPlaceByIdRequester extends Requester<PlaceModel> {
  final GetPlaceByIdParams params;

  GetPlaceByIdRequester(this.params);

  @override
  Future<void> request({bool fromRemote = true}) async {
    setLoadingState();
    var result = await getIt<PlacesRepository>().getPlaceById(params);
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

  void setLoadingState (){
    loadingState();
  }

  void setSuccessState(PlaceModel data){
    successState(data);
  }

  void refreshState(){
    successState(data!);
  }



}
