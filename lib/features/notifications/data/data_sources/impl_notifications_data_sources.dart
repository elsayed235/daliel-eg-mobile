// ignore_for_file: avoid_dynamic_calls

import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/notifications/data/data_sources/notifications_data_sources.dart';
import 'package:flutter_tdd/features/notifications/data/models/notify_model/notify_model.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: NotificationsDataSources)
class ImplNotificationsDataSources extends NotificationsDataSources {
  @override
  Future<MyResult< List<NotifyModel>>> getNotifications(bool param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getNotifications,
      requestMethod: RequestMethod.get,
      refresh: true,
      responseType: ResType.list,
      responseKey: (data) => data,
      toJsonFunc: (json) => List<NotifyModel>.from(
        json.map((e) => NotifyModel.fromJson(e)),
      ),
    );
    return await GenericHttpImpl<List<NotifyModel>>().call(model);
  }

}
