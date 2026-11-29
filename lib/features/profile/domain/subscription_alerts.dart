import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';

/// Which new-listing alerts a user wants.
///
/// These are per-user switches, not per-item follows: "tell me when a new job
/// is posted" / "…a new property". The endpoints have existed since before
/// the app did; nothing ever called them.
enum AlertKind { jobs, realEstate }

class SubscriptionAlerts {
  SubscriptionAlerts._();

  static String _set(AlertKind kind) => kind == AlertKind.jobs
      ? ApiNames.setSubscribeJob
      : ApiNames.setSubscribeRealState;

  static String _remove(AlertKind kind) => kind == AlertKind.jobs
      ? ApiNames.removeSubscribeJob
      : ApiNames.removeSubscribeRealState;

  static String _get(AlertKind kind) => kind == AlertKind.jobs
      ? ApiNames.getSubscribeJob
      : ApiNames.getSubscribeRealState;

  static Future<MyResult<bool>> setEnabled(AlertKind kind, bool enabled) {
    final model = HttpRequestModel(
      url: enabled ? _set(kind) : _remove(kind),
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      isFormData: true,
      // The switch flips optimistically, so no blocking spinner.
      showLoader: false,
    );
    return GenericHttpImpl<bool>().call(model);
  }

  /// True when the user is subscribed. The endpoint answers with the rows it
  /// has, so "any row" means on.
  static Future<bool> isEnabled(AlertKind kind) async {
    final model = HttpRequestModel(
      url: _get(kind),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      refresh: true,
      showLoader: false,
      responseKey: (data) => data["data"]?["responseData"] ?? const [],
      toJsonFunc: (json) => List<dynamic>.from(json),
    );
    final result = await GenericHttpImpl<List<dynamic>>()(model);
    return result.when(
      isSuccess: (data) => (data ?? const []).isNotEmpty,
      // Unknown reads as off, which is the safe default for notifications.
      isError: (_) => false,
    );
  }
}
