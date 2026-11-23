import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';

class GetOffersRequester extends Requester<List<OfferModel>> {
  @override
  Future<void> request({bool fromRemote = true}) async {
    var data = await getIt<HomeRemoteDataSource>().getOffers(fromRemote);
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
  void setLoadingState() {
    loadingState();
  }
}
