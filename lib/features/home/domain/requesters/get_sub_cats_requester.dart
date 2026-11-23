import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/sub_cats_params.dart';
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart';

class GetSubCatsRequester extends Requester<List<CatModel>> {
  SubCatsParams params;
  GetSubCatsRequester({required this.params});
  @override
  Future<MyResult<List<CatModel>>> request( {bool fromRemote = true}) async {
    if (params.id == "0") {
      successState([]);
      return const MyResult.isSuccess([]);
    }
    var result = await getIt<HomeRepository>().getSubCats(params);
    result.when(
      isSuccess: (data) {
        successState(data??[]);
      },
      isError: (error) {
        failedState(error, () {
          request(fromRemote: fromRemote);
        });
      },
    );
    return result ;
  }

  void setLoadingState () {
    loadingState();
  }
}
