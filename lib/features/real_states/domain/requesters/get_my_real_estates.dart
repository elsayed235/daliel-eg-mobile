import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/real_states/data/data_sources/real_states_data_sources.dart';
import 'package:flutter_tdd/features/real_states/data/models/real_state_model/real_state_model.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/get_real_e_states_params.dart';

class GetMyRealStateRequester extends Requester<List<RealStateModel>> {
  final GetRealEStateParams params;
  GetMyRealStateRequester(this.params) ;
  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<RealStatesDataSources>().getMyRealEstates(params);
    result.when(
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

  void setLoadingState (){
    loadingState();
  }
}
