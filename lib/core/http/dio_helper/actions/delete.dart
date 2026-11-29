import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_tdd/core/errors/custom_error.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/dio_helper/utils/handle_request_body.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:injectable/injectable.dart';

import '../../../helpers/loading_helper.dart';
import '../../models/request_body_model.dart';
import '../source/dio_helper.dart';
import '../utils/handle_errors.dart';

@lazySingleton
class Delete extends DioHelper {

  @override
  Future<MyResult<Response>> call(
      RequestBodyModel params) async {
    if (params.showLoader) getIt<LoadingHelper>().showLoadingDialog();
    FormData? formData = getIt<HandleRequestBody>()(params);
    try {
      var response = await dio.delete(params.url, data:  formData ??  json.encode(params.body));
      if (params.showLoader) getIt<LoadingHelper>().dismissDialog();
      return getIt<HandleErrors>().statusError(response,params.errorFunc);
    } on DioException catch (e) {
      if (params.showLoader) getIt<LoadingHelper>().dismissDialog();
      getIt<HandleErrors>().catchError(
          errorFunc: params.errorFunc, response: e.response, silent: params.silentErrors, type: e.type);
      return MyResult.isError(CustomError(
          msg: e.response == null ? HandleErrors.offlineMessage(e.type) : e.message.toString()));
    }
  }
}
