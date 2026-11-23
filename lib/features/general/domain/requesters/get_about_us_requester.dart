import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/general/data/data_sources/general_data_sources.dart';
import 'package:flutter_tdd/features/general/data/models/about_us_model/about_us_model.dart';

class GetAboutUsRequester extends Requester<AboutUsModel> {
  @override
  Future<MyResult<AboutUsModel>> request({bool fromRemote = true}) async {
    var result = await getIt<GeneralDataSources>().getAboutUs("ar");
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
    return result ;
  }

  void setLoadingState (){
    loadingState();
  }
}