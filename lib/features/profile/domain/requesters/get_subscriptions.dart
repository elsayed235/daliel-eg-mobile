import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/features/profile/domain/repository/profile_repository.dart';

import '../../../../core/requester/requester.dart';
import '../../data/models/subscription_model/subscription_model.dart';

class GetSubscriptionsRequester extends Requester<List<SubscriptionModel>> {
  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<ProfileRepository>().getSubscriptions();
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
}
