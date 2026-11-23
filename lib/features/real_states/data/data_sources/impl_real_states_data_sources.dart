// ignore_for_file: avoid_dynamic_calls

import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/real_states/data/data_sources/real_states_data_sources.dart';
import 'package:flutter_tdd/features/real_states/data/models/real_state_model/real_state_model.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/get_real_e_states_params.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/get_real_state_by_id.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/real_state_params.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: RealStatesDataSources)
class ImplRealStatesDataSources extends RealStatesDataSources {
  @override
  Future<MyResult<bool>> addRealState(RealStateParams params) async {
    HttpRequestModel model = HttpRequestModel(

      url: ApiNames.addRealState,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      requestBody: params.toJson(),
      isFormData: false,
      showLoader: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }

  @override
  Future<MyResult<bool>> removeRealState(String param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.removeRealState,
      requestMethod: RequestMethod.delete,
      responseType: ResType.type,
      requestBody: {"id": param},
      showLoader: true,
      isFormData: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }

  @override
  Future<MyResult<List<RealStateModel>>> getRealStates(
      GetRealEStateParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getRealStates,
      refresh: true,
      requestMethod: RequestMethod.post,
      isFormData: true,
      responseType: ResType.list,
      requestBody: params.toJson(),
      responseKey: (data) => data["data"],
      showLoader: false,
      toJsonFunc: (json) => List<RealStateModel>.from(
        json.map(
          (x) => RealStateModel.fromJson(x),
        ),
      ),
    );
    return await GenericHttpImpl<List<RealStateModel>>()(model);
  }
  @override
  Future<MyResult<List<RealStateModel>>> getMyRealEstates(
      GetRealEStateParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getMyRealEstates,
      refresh: true,
      requestMethod: RequestMethod.post,
      isFormData: true,
      responseType: ResType.list,
      requestBody: params.toJson(),
      responseKey: (data) => data["data"],
      showLoader: false,
      toJsonFunc: (json) => List<RealStateModel>.from(
        json.map(
          (x) => RealStateModel.fromJson(x),
        ),
      ),
    );
    return await GenericHttpImpl<List<RealStateModel>>()(model);
  }

  @override
  Future<MyResult<bool>> removeRealStateImage(String param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.removeRealStateImage,
      requestMethod: RequestMethod.delete,
      responseType: ResType.type,
      requestBody: {"id": param},
      showLoader: true,
      isFormData: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }

  @override
  Future<MyResult<bool>> editRealState(RealStateParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.editRealState,
      requestMethod: RequestMethod.put,
      responseType: ResType.type,
      requestBody: params.toJson(),
      showLoader: true,
      isFormData: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }

  @override
  Future<MyResult<RealStateModel>> getRealStateById(
      GetRealStateById params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getRealState + params.toQueryParams(),
      requestMethod: RequestMethod.get,
      responseType: ResType.model,
      responseKey: (data) => data["data"],
      showLoader: false,
      toJsonFunc: (json) => RealStateModel.fromJson(json),
    );
    return await GenericHttpImpl<RealStateModel>()(model);
  }
}
