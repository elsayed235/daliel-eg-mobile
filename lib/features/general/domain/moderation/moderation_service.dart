import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';

/// What a report points at. Must match `ReportTargetTypes` on the server.
class ReportTargets {
  ReportTargets._();

  static const String place = "place";
  static const String comment = "comment";
  static const String job = "job";
  static const String realState = "realState";
  static const String product = "product";
  static const String user = "user";
}

/// Reporting content and blocking users.
///
/// Both app stores require these from an app that carries user-generated
/// content, and the app now has a marketplace where anyone can publish.
class ModerationService {
  ModerationService._();

  static Future<MyResult<bool>> report({
    required String targetType,
    required String targetId,
    String? reason,
    String? note,
  }) {
    final model = HttpRequestModel(
      url: ApiNames.reportContent,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      isFormData: true,
      showLoader: true,
      requestBody: {
        "targetType": targetType,
        "targetId": targetId,
        if ((reason ?? '').isNotEmpty) "reason": reason,
        if ((note ?? '').isNotEmpty) "note": note,
      },
    );
    return GenericHttpImpl<bool>().call(model);
  }

  static Future<MyResult<bool>> blockUser(String userId) {
    final model = HttpRequestModel(
      url: ApiNames.blockUser,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      isFormData: true,
      showLoader: true,
      requestBody: {"blockedUserId": userId},
    );
    return GenericHttpImpl<bool>().call(model);
  }
}

/// Favourites for the kinds that are not places (products, jobs, properties).
///
/// Places keep their own `AddFavourite` endpoint and table; only the newer
/// kinds go through here.
class FavouriteService {
  FavouriteService._();

  /// Returns whether the item is favourited *after* the call.
  static Future<MyResult<bool>> toggle({
    required String targetType,
    required String targetId,
  }) {
    final model = HttpRequestModel(
      url: ApiNames.toggleFavouriteItem,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      isFormData: true,
      // The heart flips optimistically, so no blocking spinner.
      showLoader: false,
      silentErrors: true,
      responseKey: (data) => data["data"],
      requestBody: {"targetType": targetType, "targetId": targetId},
    );
    return GenericHttpImpl<bool>().call(model);
  }

  static Future<MyResult<List<String>>> listIds(String targetType) {
    final model = HttpRequestModel(
      url: ApiNames.listFavouriteItems(targetType),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      showLoader: false,
      silentErrors: true,
      refresh: true,
      toJsonFunc: (json) => List<String>.from(json.map((e) => e.toString())),
    );
    return GenericHttpImpl<List<String>>()(model);
  }
}
