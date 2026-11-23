import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/get_device_id.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_cats_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/sub_cats_params.dart';
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart';

class SubCatsRequester extends Requester<List<CatModel>> {
  int catId;

  SubCatsRequester({required this.catId});

  void setCatId(int id) {
    catId = id;
  }

  @override
  Future<MyResult<List<CatModel>>> request({bool fromRemote = true}) async {
    if (catId == 0) {
      successState([]);
      return const MyResult.isSuccess([]);
    }
    var result = await getIt<HomeRepository>().getSubCats(_catsParams());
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
    return result;
  }

  void setLoadingState() {
    loadingState();
  }

  SubCatsParams _catsParams() => SubCatsParams(id: catId.toString());
}
