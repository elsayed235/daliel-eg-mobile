import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/search_params.dart';

class FilterRequester extends Requester<List<PlaceModel>> {
  late SearchParams params;

  FilterRequester({required this.params}) {
    request(fromRemote: false);
    request();
  }

  @override
  Future<void> request({bool fromRemote = true, SearchParams? params}) async {
    loadingState();
    var result = await getIt<HomeRemoteDataSource>().search(params ?? this.params);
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
}
