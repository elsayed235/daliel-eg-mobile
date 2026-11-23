import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';

// ignore_for_file: avoid_dynamic_calls
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/general/data/data_sources/general_data_sources.dart';
import 'package:flutter_tdd/features/general/data/models/about_us_model/about_us_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/http/generic_http/api_names.dart';

@Injectable(as: GeneralDataSources)
class ImplGeneralDataSources extends GeneralDataSources {
  @override
  Future<MyResult<AboutUsModel>> getAboutUs(String param) async {
    HttpRequestModel model = HttpRequestModel(
      url: "${ApiNames.aboutUs}?lang=$param",
      responseType: ResType.model,
      requestMethod: RequestMethod.get,
      responseKey: (data) => data["data"],
      toJsonFunc: (data) => AboutUsModel.fromJson(data),
    );
    return await GenericHttpImpl<AboutUsModel>()(model);
  }
}
