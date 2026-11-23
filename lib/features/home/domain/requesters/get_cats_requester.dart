import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/get_device_id.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_cats_params.dart';
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart';

class GetCatsRequester extends Requester<List<CatModel>> {
  String deviceId = "";

  @override
  Future<MyResult<List<CatModel>>> request({bool fromRemote = true}) async {
    await getDeviceId();
    var result = await getIt<HomeRepository>().getCategories(_catsParams(fromRemote));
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

  GetCatsParams _catsParams(bool refresh) => GetCatsParams(refresh: refresh, deviceId: deviceId);

  Future<void> getDeviceId() async {
    try {
      deviceId = (await GetDeviceId().deviceId) ?? "not exist";
    } catch (e) {
      deviceId = "not exist";
    }
  }
}
