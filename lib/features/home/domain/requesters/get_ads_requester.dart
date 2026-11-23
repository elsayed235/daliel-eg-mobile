import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_tdd/features/profile/data/models/ad-model/ad_model.dart';

class GetAdsRequester extends Requester<List<AdModel>> {
  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<HomeRepository>().getAds(fromRemote);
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
  void setLoadingState () {
    loadingState();
  }
}